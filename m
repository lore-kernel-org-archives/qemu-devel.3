Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF43606A320
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQ/sOqZX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdzBq-0005eb-Ry; Wed, 16 Dec 2026 19:17:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xdzBl-0005bI-5u
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 19:17:42 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xdzBh-000105-FA
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 19:17:39 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38a18d15c4cso184571eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466655; x=1798071455; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BmTAk17elxuZ/xPr5ejUJuM3YJ89DqYC5JplI4mxSfE=;
 b=XQ/sOqZXtgeMjcltE0v92Uo1Gzcp0/VloXwGHFX2nMdIe7t1HVGCzw8f8vBkdeVh6w
 6RwLT+W4wWENoxloe9d691c4BW6SJ8MuOrL710WfrSBCRWtRAOKiXExSKKfKc47IdDyH
 ye9aa7wZPPy6/M2AmqYUPfuiSl986e9W5fJwvc/XpulkKb8Ln2ng8jHCFXpEr2khbQ47
 It2kpKnB5i95xoQH2EPYzzMNLNLr++HLxsvEGQW5QIq83IGMezYqnmVDo5umaZPBTSTs
 Tt2Bcq8YYii1G7DizL6XjCM2RrLjUtLZmTG1rnTsbJTYGm4vsQfRi6INdEVCCNxktv6n
 mHjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466655; x=1798071455;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BmTAk17elxuZ/xPr5ejUJuM3YJ89DqYC5JplI4mxSfE=;
 b=IdOLT0oXPMHVanM4pIm0U1k74QmhqcqgtkCfHp0OazXrmqQP5uCEpjmBmTNg3KH0TX
 RjWXLdEFsug+P9xzdlCa6GMlZPqsZCqkNGK/4T8+8IPmRYYutToEhCTuvHqlM+TRigkG
 OrVxzeEioIdq9h2WYvhAvBAbRScOo4dJw1bmPlGStidteJRO2Ww5yOI8J+lyAw8VmS6m
 01XRONMJMe+/y0FCTYteCsoY1ERAnmxUxQWReUjRvfG4BBSAFy4BnG7BJ1s3Jq4ytmHp
 uxx14bToUsvnbTt0t71tyan20C0SU6a+H1PuGcorp9BxKqBKsKBmYsTPktypT18PxgiN
 kG8w==
X-Forwarded-Encrypted: i=1;
 AL+hErGG4rMbodT/bD98a5xnJZpHPOg73nfH+fXe+7ltQvZ681iTlZCCYMK3xXiT+UZUA9aR4SCmMAynC8xm@nongnu.org
X-Gm-Message-State: AB4q+uHhWVjyrYx3EzP3oBPm3S9+GBG5Emr342Z+pUQAeJ6rOygeJMrT
 /2fWRimuTEMJCF+mWzatCBsu9Ummg/tqTfkbTQrRjrLGV+Q6qJuOF8pA
X-Gm-Gg: AZFdTZco67iPCXCA393ohQqXQsbu5jFtPW5y6FqbdmHy209pMzHWFrClvRfLAHvZ09+
 CR2WpJhqPeniXXy1w9Vgj9KVQ+0zVRaERvAyher6X150Xc2ja20ZrroShpckNZoD7cUynwVJvKn
 s9PdlpBpas+rLFzpPH83xdDizyJhFxed0aMh+MXA3HPpUn4G9IaFu8XCOrfmw6Y7AzHVwvHx9U5
 HsuXZFmvtlw/ohJ0Dyhlexrf3a9UgzUJ2AhtMgGcSYB1Xl5KZ9B1OMtgBy72xy+QG06w/1na8Q+
 vZLZDyEoNuXBClv4lZ9sPl9Itaki2+0HEz3mK9jV8dbERSstIvIyQW4Xbg/L2xugF/OPeFVi9+g
 Y96+aLaihLc/M+lLSCHqOjX2M9gCUxPZBpaA37lu5soZIgegAS1FnLKzjugG0PBPYCzE4DNuWRq
 0J41s4qUe5B8IEOIP56wNS2neaEgPIknay02feUYRvZuwA4bMLYFvmzMcHmEaY1y9hOxrgSMx++
 Lwb4Dx7TdLY4m4+TrlKpszr06eY2tLpSoEM8F8m3w45tafy3+QA/5LhfkH97JvM+A62oeiHzsTz
 to/oMBcdFGD6W/UBJxuXI9spP6sA1bS+2u2vzDp/xsR2WMI2LETqffrNrU4rVqmT/CJ5+owVcS6
 jmhJD
X-Received: by 2002:a05:7300:72cd:b0:386:b7d0:adb3 with SMTP id
 5a478bee46e88-38a543485c7mr6407233eec.30.1797466654771; 
 Wed, 16 Dec 2026 16:17:34 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a60b81sm17136626eec.22.2026.12.16.16.17.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:34 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 17 Dec 2026 09:20:40 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 01/13] hw/cxl: Reject any commands with a len_in
 greater than payload_max.
Message-ID: <ayMq2LbuiBQO_tPS@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-2-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-2-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:01:11PM -0800, Jonathan Cameron wrote:
> Oversized variable length commands are not validated elsewhere so put a top
> level limit in place. For the mailbox accessed via OoB interfaces the host
> may request a smaller size for traffic being sent to it. Until now the two
> values have been identical but this is incorrect as that request should
> not affect traffic from host to device. If the host wants that to be
> smaller it can just send less!  Fix that by introducing a size that
> applies only in the response direction.  For normal inband mailboxes
> the two values will always be equal.
> 
> Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
> Fixes: 1000158f0318 ("hw/cxl: Support get/set mctp response payload size")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c  | 19 ++++++++++++++-----
>  include/hw/cxl/cxl_device.h |  1 +
>  2 files changed, 15 insertions(+), 5 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index f2dfdb9ca4..1bc3c6757a 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -457,7 +457,7 @@ static CXLRetCode cmd_get_response_msg_limit(const struct cxl_cmd *cmd,
>      } QEMU_PACKED *get_rsp_msg_limit = (void *)payload_out;
>      QEMU_BUILD_BUG_ON(sizeof(*get_rsp_msg_limit) != 1);
>  
> -    get_rsp_msg_limit->rsp_limit = (uint8_t)log2(cci->payload_max);
> +    get_rsp_msg_limit->rsp_limit = (uint8_t)log2(cci->response_payload_max);
>  
>      *len_out = sizeof(*get_rsp_msg_limit);
>      return CXL_MBOX_SUCCESS;
> @@ -471,6 +471,7 @@ static CXLRetCode cmd_set_response_msg_limit(const struct cxl_cmd *cmd,
>                                               size_t *len_out,
>                                               CXLCCI *cci)
>  {
> +    size_t new_size;
>      struct {
>          uint8_t rsp_limit;
>      } QEMU_PACKED *in = (void *)payload_in;
> @@ -484,7 +485,11 @@ static CXLRetCode cmd_set_response_msg_limit(const struct cxl_cmd *cmd,
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> -    cci->payload_max = 1 << in->rsp_limit;
> +    new_size = 1 << in->rsp_limit;
> +    if (new_size > cci->payload_max) {
> +        return CXL_MBOX_INVALID_INPUT;
> +    }
> +    cci->response_payload_max = 1 << in->rsp_limit;
>      out->rsp_limit = in->rsp_limit;
>  
>      *len_out = sizeof(*out);
> @@ -607,7 +612,7 @@ static CXLRetCode cmd_get_physical_port_state(const struct cxl_cmd *cmd,
>          return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
>      }
>      /* Check if what was requested can fit */
> -    if (sizeof(*out) + sizeof(*out->ports) * in->num_ports > cci->payload_max) {
> +    if (sizeof(*out) + sizeof(*out->ports) * in->num_ports > cci->response_payload_max) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> @@ -1192,7 +1197,7 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
>  
>      get_log = (void *)payload_in;
>  
> -    if (get_log->length > cci->payload_max) {
> +    if (get_log->length > cci->response_payload_max) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> @@ -1610,7 +1615,7 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>      if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
>          return CXL_MBOX_UNSUPPORTED;
>      }
> -    if (get_feature->offset + get_feature->count > cci->payload_max) {
> +    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> @@ -4626,6 +4631,9 @@ int cxl_process_cci_message(CXLCCI *cci, uint8_t set, uint8_t cmd,
>      if (len_in != cxl_cmd->in && cxl_cmd->in != ~0) {
>          return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
>      }
> +    if (len_in > cci->payload_max) {
> +        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
> +    }
>  
The caller, mailbox_reg_write() copies the payload before we get here:

	pl_in_copy = g_memdup2(pl, len_in);

Move the check there?

- Anisa
>      /* Only one bg command at a time */
>      if ((cxl_cmd->effect & CXL_MBOX_BACKGROUND_OPERATION) &&
> @@ -4785,6 +4793,7 @@ void cxl_init_physical_port_control(CXLPhyPortPerst *perst)
>  void cxl_init_cci(CXLCCI *cci, size_t payload_max)
>  {
>      cci->payload_max = payload_max;
> +    cci->response_payload_max = payload_max;
>      cxl_rebuild_cel(cci);
>  
>      cci->bg.complete_pct = 0;
> diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
> index 608d05165a..d961f06993 100644
> --- a/include/hw/cxl/cxl_device.h
> +++ b/include/hw/cxl/cxl_device.h
> @@ -208,6 +208,7 @@ typedef struct CXLCCI {
>      } fw;
>  
>      size_t payload_max;
> +    size_t response_payload_max;
>      /* Pointer to device hosting the CCI */
>      DeviceState *d;
>      /* Pointer to the device hosting the protocol conversion */
> -- 
> 2.43.0
> 

