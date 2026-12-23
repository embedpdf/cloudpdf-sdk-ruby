# frozen_string_literal: true

module CloudPDF
  module Doc
    module Signatures
      class Client
        # @param client [CloudPDF::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Describes the bytes the layer is over: the base version's signatures plus the layer's own edits as the last
        # revision. Signed bytes (contents, digests, revision prefixes) are served per base version under /versions.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :doc_id
        # @option params [String] :layer_name
        # @option params [String, nil] :document_password
        #
        # @example
        #   client.doc.signatures.list(
        #     doc_id: "docId",
        #     layer_name: "layerName"
        #   )
        #
        # @return [CloudPDF::Types::DocSignaturesListResponse]
        def list(request_options: {}, **params)
          params = CloudPDF::Internal::Types::Utils.normalize_keys(params)
          headers = {}
          headers["X-Document-Password"] = params[:document_password] if params[:document_password]

          request = CloudPDF::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "v1/docs/#{URI.encode_uri_component(params[:doc_id].to_s)}/layers/#{URI.encode_uri_component(params[:layer_name].to_s)}/signatures",
            headers: headers,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise CloudPDF::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : CloudPDF::Types::DocSignaturesListResponse.load(response.body))
          else
            error_class = CloudPDF::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :doc_id
        # @option params [String] :layer_name
        # @option params [String] :signing_id
        # @option params [String, nil] :document_password
        #
        # @example
        #   client.doc.signatures.cancel(
        #     doc_id: "docId",
        #     layer_name: "layerName",
        #     signing_id: "signingId"
        #   )
        #
        # @return [CloudPDF::Types::DocSignaturesCancelResponse]
        def cancel(request_options: {}, **params)
          params = CloudPDF::Internal::Types::Utils.normalize_keys(params)
          headers = {}
          headers["X-Document-Password"] = params[:document_password] if params[:document_password]

          request = CloudPDF::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "DELETE",
            path: "v1/docs/#{URI.encode_uri_component(params[:doc_id].to_s)}/layers/#{URI.encode_uri_component(params[:layer_name].to_s)}/signatures/#{URI.encode_uri_component(params[:signing_id].to_s)}",
            headers: headers,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise CloudPDF::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : CloudPDF::Types::DocSignaturesCancelResponse.load(response.body))
          else
            error_class = CloudPDF::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # `cms` is the detached CMS over the prepared digest, base64. `expectedVersion` must be what prepare returned.
        # Idempotent by signing id: the same CMS again answers `already-completed`. The new version is the layer's own:
        # only this layer moves to it, and the document and every other layer stay as they were. Refetch the manifest
        # after a completion.
        #
        # @param request_options [Hash]
        # @param params [CloudPDF::Doc::Signatures::Types::DocSignaturesCompleteRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :doc_id
        # @option params [String] :layer_name
        # @option params [String] :signing_id
        # @option params [String, nil] :document_password
        #
        # @example
        #   client.doc.signatures.complete(
        #     doc_id: "docId",
        #     layer_name: "layerName",
        #     signing_id: "signingId",
        #     cms: "cms",
        #     expected_version: {
        #       base_sha256: "baseSha256",
        #       edits_version: 1
        #     }
        #   )
        #
        # @return [CloudPDF::Types::DocSignaturesCompleteResponse]
        def complete(request_options: {}, **params)
          params = CloudPDF::Internal::Types::Utils.normalize_keys(params)
          request_data = CloudPDF::Doc::Signatures::Types::DocSignaturesCompleteRequest.new(params).to_h
          non_body_param_names = %w[docId layerName signingId X-Document-Password]
          body = request_data.except(*non_body_param_names)

          headers = {}
          headers["X-Document-Password"] = params[:document_password] if params[:document_password]

          request = CloudPDF::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "v1/docs/#{URI.encode_uri_component(params[:doc_id].to_s)}/layers/#{URI.encode_uri_component(params[:layer_name].to_s)}/signatures/#{URI.encode_uri_component(params[:signing_id].to_s)}/complete",
            headers: headers,
            body: body,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise CloudPDF::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : CloudPDF::Types::DocSignaturesCompleteResponse.load(response.body))
          else
            error_class = CloudPDF::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Exactly one of `since.signature=<index>` or `since.revision=<index>`; the layer's pending edits are the end.
        # `level=fill|annotate|lta|none` evaluates exploratorily and never becomes a verdict. For history between two
        # base revisions use the version analysis.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :doc_id
        # @option params [String] :layer_name
        # @option params [Integer, nil] :since_signature
        # @option params [Integer, nil] :since_revision
        # @option params [CloudPDF::Doc::Signatures::Types::AnalysisSignaturesRequestLevel, nil] :level
        # @option params [String, nil] :document_password
        #
        # @example
        #   client.doc.signatures.analysis(
        #     doc_id: "docId",
        #     layer_name: "layerName"
        #   )
        #
        # @return [CloudPDF::Types::DocSignaturesAnalysisResponse]
        def analysis(request_options: {}, **params)
          params = CloudPDF::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["since.signature"] = params[:since_signature] if params.key?(:since_signature)
          query_params["since.revision"] = params[:since_revision] if params.key?(:since_revision)
          query_params["level"] = params[:level] if params.key?(:level)

          headers = {}
          headers["X-Document-Password"] = params[:document_password] if params[:document_password]

          request = CloudPDF::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "v1/docs/#{URI.encode_uri_component(params[:doc_id].to_s)}/layers/#{URI.encode_uri_component(params[:layer_name].to_s)}/signatures/analysis",
            headers: headers,
            query: query_params,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise CloudPDF::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : CloudPDF::Types::DocSignaturesAnalysisResponse.load(response.body))
          else
            error_class = CloudPDF::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Multipart: a JSON `body` part (field, subFilter, digest, contentsSize, signer, certify, lock), naming the
        # appearance PDF it may carry as `resources: { appearance: '<key>' }`, and that PDF as the part
        # `resource:<key>`. A certification (`certify.permission`) additionally requires `doc.sign.certify`. The layer
        # is read-only until the signing completes, is cancelled, or expires (15 minutes). Without a `field` the engine
        # makes one of no size, under a name no other field has, and the answer names it in `field`. That needs
        # `doc.sign` for the document. A document timestamp (`kind: 'timestamp'`) may leave it out since 3.3, a
        # signature since 3.10. The signature is made over the layer's own base: the upload, or the version its last
        # signature made.
        #
        # @param request_options [Hash]
        # @param params [void]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :doc_id
        # @option params [String] :layer_name
        # @option params [String, nil] :document_password
        #
        # @example
        #   client.doc.signatures.prepare(
        #     doc_id: "docId",
        #     layer_name: "layerName"
        #   )
        #
        # @return [CloudPDF::Types::DocSignaturesPrepareResponse]
        def prepare(request_options: {}, **params)
          params = CloudPDF::Internal::Types::Utils.normalize_keys(params)
          body = Internal::Multipart::FormData.new

          if params[:file]
            body.add_file(
              name: "file",
              file: params[:file]
            )
          end

          request = CloudPDF::Internal::Multipart::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "v1/docs/#{URI.encode_uri_component(params[:doc_id].to_s)}/layers/#{URI.encode_uri_component(params[:layer_name].to_s)}/signatures/prepare",
            body: body,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise CloudPDF::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : CloudPDF::Types::DocSignaturesPrepareResponse.load(response.body))
          else
            error_class = CloudPDF::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Each entry is one DER object, base64. It reads the layer as it is now, so entries stored and not yet sealed by
        # a signature are among them. Arrived in 3.3.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :doc_id
        # @option params [String] :layer_name
        # @option params [String, nil] :document_password
        #
        # @example
        #   client.doc.signatures.validation_info(
        #     doc_id: "docId",
        #     layer_name: "layerName"
        #   )
        #
        # @return [CloudPDF::Types::DocSignaturesValidationInfoResponse]
        def validation_info(request_options: {}, **params)
          params = CloudPDF::Internal::Types::Utils.normalize_keys(params)
          headers = {}
          headers["X-Document-Password"] = params[:document_password] if params[:document_password]

          request = CloudPDF::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "v1/docs/#{URI.encode_uri_component(params[:doc_id].to_s)}/layers/#{URI.encode_uri_component(params[:layer_name].to_s)}/signatures/validation-info",
            headers: headers,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise CloudPDF::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : CloudPDF::Types::DocSignaturesValidationInfoResponse.load(response.body))
          else
            error_class = CloudPDF::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end

        # Each entry is one DER object of at most 16 MiB, base64. An entry the file already holds, byte for byte, is not
        # stored again: `added` counts the new ones. An entry that is not one DER object fails the request and nothing
        # is stored; the error names it, as in `certificates[1]`. The server stores what it is given and asks no
        # certificate authority: collect the answers first. It needs `doc.sign` for the document, not for a group of
        # fields, and is refused after a certification that allows no changes. It cannot be undone, and it leaves undo
        # for earlier changes as it was. Arrived in 3.3.
        #
        # @param request_options [Hash]
        # @param params [CloudPDF::Doc::Signatures::Types::DocSignaturesAddValidationInfoRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :doc_id
        # @option params [String] :layer_name
        # @option params [String, nil] :document_password
        # @option params [String, nil] :idempotency_key
        #
        # @example
        #   client.doc.signatures.add_validation_info(
        #     doc_id: "docId",
        #     layer_name: "layerName"
        #   )
        #
        # @return [CloudPDF::Types::DocSignaturesAddValidationInfoResponse]
        def add_validation_info(request_options: {}, **params)
          params = CloudPDF::Internal::Types::Utils.normalize_keys(params)
          request_data = CloudPDF::Doc::Signatures::Types::DocSignaturesAddValidationInfoRequest.new(params).to_h
          non_body_param_names = %w[docId layerName X-Document-Password Idempotency-Key]
          body = request_data.except(*non_body_param_names)

          headers = {}
          headers["X-Document-Password"] = params[:document_password] if params[:document_password]
          headers["Idempotency-Key"] = params[:idempotency_key] if params[:idempotency_key]

          request = CloudPDF::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "v1/docs/#{URI.encode_uri_component(params[:doc_id].to_s)}/layers/#{URI.encode_uri_component(params[:layer_name].to_s)}/signatures/validation-info",
            headers: headers,
            body: body,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise CloudPDF::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : CloudPDF::Types::DocSignaturesAddValidationInfoResponse.load(response.body))
          else
            error_class = CloudPDF::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code)
          end
        end
      end
    end
  end
end
