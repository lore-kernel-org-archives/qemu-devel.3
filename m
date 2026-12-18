Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA58606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bM+vBGjQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefSx-0008U5-T8; Fri, 18 Dec 2026 16:26:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xefSs-0008TJ-3H
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:26:11 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xefSq-0002ta-4X
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:26:09 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f3f8e00920so5762095ad.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 13:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797629166; x=1798233966; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MgB7luT0YXBWumn+KlOMNlqcUZr9HR40ZPUzuywFVfk=;
 b=bM+vBGjQKO+oHObdisI7d8pf15+FggpZuhORZbbOTNWW1Z1tF6zbcDM+3Y7jtDRAcs
 zt6YLkacfQY8d4xo+nV/rkYydgRh2z5PFWdrFaR10RBmprGWQqHptgNDhP5QlNZNrXLe
 CDMxIERQ0FSo7cF4gX+L9tddHhXBivxAGTWpgZ9NYsM215lyF69Oj/E80DA7H7J68b6w
 /1zMcHWMfjheNARtgB+EO4fKMVNwcKx4Vag7OM4js8NsIG+6FjUq71duFrsEz/cJiWgF
 ocanOPDvtT/2ILagjqdWRtnJG+48zHNKz58ovubn3/UIKhA+IJxoTSaZB1qygScfWIUN
 riyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629166; x=1798233966;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MgB7luT0YXBWumn+KlOMNlqcUZr9HR40ZPUzuywFVfk=;
 b=t+4MKT/3kn/haUjaWiMe1J3D4cULUjLqymhE+VlGBeV3F0OO4lTWE2AIWMOhkamiMd
 5JAeloy3emmZUk3YwxjNKcg/UJRdtnjXuUm28N6T12xx8phHbxiMSdy+IP2ZJbHcqfJx
 zpyzXaAA1+twZLCIFsjG5lCc6zmhJcG4bjkunamFbuBKGiBWhTuO1Q/YGJ3h27QMfkJr
 Hps4qQBkqIj5pA9jWKH1Z774FpDESVxrxzAZYY4nnmqDLcD3CJB+cHr1/ErlJj9xUIXY
 xa1H86CVcXXO5okZdnr1Xi9ERoIWYmyFNfXjuM7Qdf/Y92yiq4koEeIvBxcmN845gLkH
 jUyA==
X-Forwarded-Encrypted: i=1;
 AL+hErEP5GYLKBa4oYE4HJrXh5Y6/6QFOZXbTN83aKGRJ1UgJBDKmDe04EhnHOyXft3ZyWIkyKsz/vLUo9o/@nongnu.org
X-Gm-Message-State: AB4q+uEATafiit1IOdrnmBuikRiwCmEo80BtOsjCzFbjDPAz2jPO7hjS
 I2Ax032Xz2Kf0asVew+8PGpUfY00JtVVPrnhzgb3MxB0zfMb9tzGd/af
X-Gm-Gg: AZFdTZeLsRV0PdDXfuhB9aa2S8YG6wy9BPpkYqTub7IP5N3jIRpbBkMLxbLIG6pEG8e
 /9R9Qg4Q9zRhu+iB+QV2hLyLGoHGpOlRWijkN1unFUR8eaHe3HPECsXwP0ETVGnoue25uC4V+NC
 YePHvhlHREsbdx/lfY5XYs9PLS3KZz2y4OnpcEO72BhzAUZLfeaKn39I69BlGzkEt2WMgZjdmqj
 KUZNAEPL9SnzYWANiErgASNC/WKPnVYilWHlrQWrx0ujF0KG0L97XjHew++vI8ivheJw/EchGcs
 LUieLWgIt7UhiPltG6bt8Pj9dqLfQwizJ4+1REAS2tiecCgJ17cWKxDQxXUpeSBC4CdyGorHwm1
 Lvd4ikH0OcwVkPPPIK1R7sorSyg7nBq+EpSOJCZlHwNSiAEKEmigWs1okV4dWUZLFrvNDEZV1SQ
 yKPFQfd1UN9bhinobDHQaXTjOCKTH8KN2IiJ/OaPQ/CFF19Kp141sF+zGNZtRtHnplsTcRjTn6k
 D2Aayqy9Vw7eL2xrtXgTKUKs5cbSmhnnsiYK/+Zqu2ZOKWWv2FnwDu5oIQAYquyIm65J5Wq5yDp
 oAeC1IbDP9O549QuNJqkvzUfH1NvMt4aUDgnbBxIHEgKZvVGcRIfxULyU8JTfRLbFKpOuh8jrm7
 yOMLF
X-Received: by 2002:a17:902:ce8f:b0:2f1:185d:b2b3 with SMTP id
 d9443c01a7336-2f58089194fmr6818625ad.15.1797629166383; 
 Fri, 18 Dec 2026 13:26:06 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cf900esm104804125ad.69.2026.12.18.13.26.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:26:06 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 06:29:09 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 13/13] hw/cxl: Fixes for multipart set feature
Message-ID: <ayWlpT1MXGge1QjV@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-14-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-14-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=anisa.su887@gmail.com; helo=mail-pl1-x62d.google.com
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

On Thu, Dec 03, 2026 at 02:01:23PM -0800, Jonathan Cameron wrote:
> The flow for these commands when using multiple messages to send the
> full comamnd is initiate, continue x n, finish.
> 
s/comamnd/command
> There are two bugs around deviations from this ordering.
> - If initiate is called before either an abort or finish has cleaned
>   up the previous multipart message, then should return
>   CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS error code.
> - If an abort happens, then everything should be reset similarly to
>   what happens on finalize. That then needs to return success.
> 
> Make those two cases work as expected.
> 
> Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
> Fixes: d88f66741410 ("hw/cxl/cxl-mailbox-utils: Add device patrol scrub control feature")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 3187adc311..129f238587 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1768,7 +1768,19 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
>  
>      data_transfer_flag =
>                hdr->flags & CXL_SET_FEATURE_FLAG_DATA_TRANSFER_MASK;
> +    if (data_transfer_flag ==  CXL_SET_FEATURE_FLAG_ABORT_DATA_TRANSFER) {
Spec says "An attempt to call Set Feature with Action = Abort Data
Transfer for a Feature whose data has been fully transferred shall fail
with Invalid Input."

if (qemu_uuid_is_null(set_feat_info->uuid))
	return CL_MBOX_INVALID_INPUT;

> +        memset(&set_feat_info->uuid, 0, sizeof(QemuUUID));
> +        set_feat_info->data_transfer_flag = 0;
> +        set_feat_info->data_saved_across_reset = false;
> +        set_feat_info->data_offset = 0;
> +        set_feat_info->data_size = 0;
NNot necessary for correctness, since the next initiate will start from
offset 0 and overwrite, but the block that clears set_feat_info for FULL
and FINISH below also clear the data buf:

	if (qemu_uuid_is_equal(&hdr->uuid, &patrol_scrub_uuid)) {
            memset(&ct3d->patrol_scrub_wr_attrs, 0, set_feat_info->data_size);
        } ... same for the other features

Maybe factor the whole if/else-if chain into a helper and call from
here, so abort also explicitly clears the buf.

> +        return CXL_MBOX_SUCCESS;
> +    }
> +
>      if (data_transfer_flag == CXL_SET_FEATURE_FLAG_INITIATE_DATA_TRANSFER) {
> +        if (set_feat_info->data_size) {
Other parts of function uses !qemu_uuid_is_null() to determine if a transfer is
in progress. For consistency, better to check uuid

Thanks,
Anisa

> +            return CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS;
> +        }
>          set_feat_info->uuid = hdr->uuid;
>          set_feat_info->data_size = 0;
>      }
> @@ -1972,8 +1984,7 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
>      }
>  
>      if (data_transfer_flag == CXL_SET_FEATURE_FLAG_FULL_DATA_TRANSFER ||
> -        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_FINISH_DATA_TRANSFER ||
> -        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_ABORT_DATA_TRANSFER) {
> +        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_FINISH_DATA_TRANSFER) {
>          memset(&set_feat_info->uuid, 0, sizeof(QemuUUID));
>          if (qemu_uuid_is_equal(&hdr->uuid, &patrol_scrub_uuid)) {
>              memset(&ct3d->patrol_scrub_wr_attrs, 0, set_feat_info->data_size);
> -- 
> 2.43.0
> 

