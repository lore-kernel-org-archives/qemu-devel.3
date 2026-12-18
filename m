Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A741B60704EF
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhB4Zoh7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xedYa-0006Zj-3j; Fri, 18 Dec 2026 14:23:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xedYX-0006ZJ-JU
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:23:53 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xedYV-0002c3-F5
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:23:53 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-386ab9ab619so3928350eec.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797621829; x=1798226629; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Zu0Hkq1DJyNtQmPsxiO29QO2TvohGIMMDQXwi5wqpvo=;
 b=EhB4Zoh7bV8rSfHWJuFdzQf1O7mDuZdliR09OXNtmDNP/WAy0EOrW9XOzL3u68cYr+
 PO12pm102/C/0t9VQxUx5lhzxgfjAz8eKE/KXaxE+NoAA8kzQHtvkutYLkwDIH3tgKrp
 9bMHNv5MX4L248Nis3SOnE2BKqUPekJ58ozQlEHwv1K1rQ2RvUBc7s15rOXWIg4ngVFP
 dBFIbtcWb+ClFsXq0uvZ5eYG5gPWMYI3MhUFsrO5FehWdBW/+fP+hqyx3hiz/rBfJVDd
 Or/wV71AxsYUHZGCT2SmEtIcPGDiIhmXZFpx+FB2tIMcjTqUwKY2NsxWg6jn8bW+vJmG
 mEZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621829; x=1798226629;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zu0Hkq1DJyNtQmPsxiO29QO2TvohGIMMDQXwi5wqpvo=;
 b=eCtvAft3yeR68a/nNh3mUZCLkK0PXP1G70W1ZwmbEzyMBLUfZj+R9DA4X1j0tWk6Pt
 GJctbNCQNjdwnWvo7KsTPK3RVutN3YyA53WS5Obxhg8X6w9SeL5VT5mdxJn7YGNixTl7
 DrxYRlB3He3NAAPNw7djvqUaZ/Vji11WRGXsqABJApJPVKTVHWGulmanlrt7JBD9flKL
 YrSpfsmB157k9DvofgLMy4EXpONuj7ystm6U/v00nglQiX+DACjcnCmXIkB+w0akYBxV
 eWMyDU5YSDvH4w6pcbiU21XzkZb4AJ+ZFYftd3eJXJb3TOBUhZa1qs0E3XXjwaykXCiN
 e7yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGU4/kebIB3zWcNfTEWJQciUqjyIwBUZ2t8XIWsvVUDATl5rKXuB3U5FRg6FT3BC09EViqEK04Zl653@nongnu.org
X-Gm-Message-State: AB4q+uGrCRthK+3bwinV+NGibAGYL11bDYrl6yVN/bxvEYoNwfWTLS6I
 XrnkL0AMnrYMJpcq0CTF4IYKcHDbgrbTjcotpAoMrQiHjuTcGbYl4+Gq
X-Gm-Gg: AZFdTZcZwErDmvE8907Hs4ZbTMXhX4W+R+Jz1jQjH3eAw7mgJJAaSYNeVdf2PWGiwuk
 XZDjQSt8CIQqinaQnod2Q6KlvJXPCdb383LAqz1CqIpqupkIa1CKIVdgfsSH7QrXtcPsKv7SNh6
 8aLWK+VLAF/+0OQ9PgVw8+broxEPBcOoOZ47ZJz1AVZHllGz6I7iJS1MbToxkJXHm4fq2cpo/0/
 GE/MDY57Q0EdoCfY8nkXVx3OJ0SXr+YhyW/hw6xsE/RSaINdK3sSU6FIAQf/1B0LTuQWnlUqAuz
 VtrAWPJ8tKg0qsDc5l3R/3yDX2tY9qqqP65EeeeM6f/GGURYVd9oI487WFvYg/RuSHUHhuzaFej
 A4y1NSnJX6c/pVFw5U3LC7U6RGleuWxjq9vtMQf8PMvMCBfxdVID447NhA0hVpF6aq4sfUbUALL
 CCRJFBVHXfhp9qswExsk5xHSYY/QrX2Zl+7N3mdt76LwihfbQGfjouvf9UhnOuZ04IkRdcsZm0X
 HZtF5AoDn5wCryN/2kL/cduFesVdPM615c9Q2XblEGJampoNFAAS3/lCHcraKPE0njDMoYQpCPn
 tTCeX7Yotf7x4vqpKxO5rCnGsTK4pKnOKDSZ8eBCXWjTq26QXG1UBUbG1bCsJvCx2rQtiM9wQVf
 QAh9/r+D7DRpPQYUAaWh8MEGcwA==
X-Received: by 2002:a05:693c:4512:20b0:387:4916:5f2c with SMTP id
 5a478bee46e88-38a726d3865mr5958209eec.31.1797621829239; 
 Fri, 18 Dec 2026 11:23:49 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm30954355eec.2.2026.12.18.11.23.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:23:48 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 04:26:52 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 11/13] hw/cxl: For features check size that would be
 returned not what is requested.
Message-ID: <ayWI_LwzUeVZ3jNA@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-12-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-12-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x1333.google.com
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

On Thu, Dec 03, 2026 at 02:01:21PM -0800, Jonathan Cameron wrote:
> Subtle spec point that it is acceptable to issue a request that could not
> be satisfied within the response size, as long as the actual smaller amount
> of data to satisfy the request is available.  E.g. can request such that size
> X is needed for x elements. But there are only y elements, so the device will
> only return size Y which does fit.
> 
> End result is move the check to after the response size is known and only
> fail if that does not fit in the buffer.
> 
> In practice Linux doesn't request more than will fit, but maybe other OS
> does.
> 
Since the same check is in all if/else if branches, I think you can just
add it once at bottom of function? See below

> Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
> AI-used-for: Test generation + spec references to understand the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 35 ++++++++++++++++++++++++++++++++---
>  1 file changed, 32 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index d443ebb0da..b35113d8b1 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1609,9 +1609,6 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>      if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
>          return CXL_MBOX_UNSUPPORTED;
>      }
> -    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
> -        return CXL_MBOX_INVALID_INPUT;
> -    }
>  
>      if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
>          if (get_feature->offset >= sizeof(CXLMemPatrolScrubReadAttrs)) {
> @@ -1620,6 +1617,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemPatrolScrubReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->patrol_scrub_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1629,6 +1630,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          }
>          bytes_to_copy = sizeof(CXLMemECSReadAttrs) - get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->ecs_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1639,6 +1644,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSoftPPRReadAttrs) -
>                          get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->soft_ppr_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1649,6 +1658,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemHardPPRReadAttrs) -
>                          get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->hard_ppr_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1660,6 +1673,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->cacheline_sparing_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1670,6 +1687,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->row_sparing_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1680,6 +1701,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->bank_sparing_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1690,6 +1715,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->rank_sparing_attrs + get_feature->offset,
>                 bytes_to_copy);
....
 } else {
        return CXL_MBOX_UNSUPPORTED;
    }

 +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
 +            return CXL_MBOX_INVALID_INPUT;
 +        }

    *len_out = bytes_to_copy;

    return CXL_MBOX_SUCCESS;
}

^ instead of same check in multiple places.

Thanks,
Anisa
> -- 
> 2.43.0
> 

