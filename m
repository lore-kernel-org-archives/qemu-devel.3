Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD7F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3Wiu2Lc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xedKm-000632-8W; Fri, 18 Dec 2026 14:09:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xedKl-00062t-M5
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:09:39 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xedKj-0007eK-OD
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:09:39 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so10009057b3.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797620976; x=1798225776; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0zbiks9wcKs4OduKMUjIYt2b96dF2+/L3R4p7UF0Q4s=;
 b=Z3Wiu2LcnWqbKfJItGNV5iWet9m6qyTisteEoDV/GYKezOTt8cQQeQJYKAOAOAglWn
 pA7Ulj9tyW4zu8U7kBf57Mp1PrfE+GV/umD91hxY53E27mhFeclOHj6UN3aKnCcCyKwS
 S+TN326JAD0Z65djqGV6erhQnGORz511Xkk111PUb0ZMyS15zRVIiVw5BsOe38QrUghu
 15RTxATYVfdLOo4L1Y6u6swGJsaVgvzZjcirwbrdNN/fg8qw/rcyIm5lUXB6/rmGe0MA
 r9g0/x3wVo6zbreRbHIhHi1mHf1XcOrwFT/iatJ8N9O8q/J1BXoU0xl7xzidDyxW75dY
 AhhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797620976; x=1798225776;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0zbiks9wcKs4OduKMUjIYt2b96dF2+/L3R4p7UF0Q4s=;
 b=R79DFySyZbBQUIIzrlCxf9rxvOhedsJW78YA3UfBNhqy6neYOO87a5yad/S55KH4er
 qF4Rv33kuPleQNXlX4H3cSz6hF1eWkJhMVworWXYR1kdGN7eLc0XN/5LxoIZV+1JyWbv
 M0P7Dk2ItxOijnIMr2cPO3g6lUW9amygspzUU/osl7+9xYm0t+2StnBAWdZ9lPd2LMZ6
 IbtiuFPLtAH053n9zzF8GaJKUxzaML6YFiH/Aq2t8dT8dyVJ/VZA9pe2YJhjpKy8zbor
 70ShtUuCoqRt1ROQItFvWORANflYzLUaNGGhmBz4yR8JROxhbm368+jzIFbGUEgAietf
 ZKew==
X-Forwarded-Encrypted: i=1;
 AL+hErGRI/EWIXLWDnVNjB1K/1tk5Z8wKVEUcsyhppu2K+DCZADjpMtiH3k5+n2s8g+I9hXkx0XShsrIZybT@nongnu.org
X-Gm-Message-State: AB4q+uG7HQNhH8ZceVbDjgVuA6qQrLxuoI3Xn2XwSu61mRl8jUII2Nzu
 ETg1xZuREX8M9/Ex2bxzcvBG70z2RMVQV5NCH9mwVnjBhOW7+hRVrit/
X-Gm-Gg: AZFdTZd3/NgOj+d2YMUWIYnUwVCUiLRWPGQHEln5TiBJy8EwbltLPw/13+VcbWRbXrN
 zyUGgBFDYjF8M5z7s4kNq1aEb0ejFF6/G1TtFcgquNDGNhW2m0lFW0Bs2VhwLaU7JpkG0AQl0Ns
 bMkdXStddBqAPMs386bWRuJBpSTmwIH2v2lm2adk8rcJrUWsGaddyx2TYKrPplbvAbtD7PWXRZW
 qMXgeU/3dK3aaRDZfOKCcmYYeUvd31FEaMRlcH1re+xkuyxJN+bIfUxHmYyVNd4qovuofVJHT7M
 OBNEj7JkRnPwAeF7gVxdR9Ag5pHuJpYki6b4+7mEWtl0RttylR76rdmJH27N0HB0iO2nQ6/eCmA
 GlD1rY5c/a6NATb9K/Ls4+8oymWhIrSNZLeCEzxGO6e8+nHY1i8tS9PQ9ZXDXEkEm7rV+u48Znh
 DFZw5IKyJFp+VqLCXrtWwLlY4CTQPwHsI4Jsvn7djcHjYYnwCxCnLToWbcSh9D3aFck7oT8f9Nf
 rvFBQl5SM3NgSqWIhBlpk/QLruHO3FUndwo8ouqIqxWqJm+3yXL/FVSV9a/SyDGWKx/J0v8BBB/
 I6OGzkbLe01iTFkNrdo/vE6K7kzMCQPvY3Zf73ie+xp9JxOYggO9A34i0TemSC6o6cGwp+Oe89y
 Goal+Tvm3HR14Zt8XJ0JceJEqEQI=
X-Received: by 2002:a05:690c:6a08:b0:8b5:5f32:d40c with SMTP id
 00721157ae682-8b8dcb19cfemr3504817b3.14.1797620976295; 
 Fri, 18 Dec 2026 11:09:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8482b4esm57968877b3.39.2026.12.18.11.09.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:09:36 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 04:12:38 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 10/13] hw/cxl: For features don't claim ability to
 report default value.
Message-ID: <ayWFptQTKPQXQ2EG@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-11-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-11-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=anisa.su887@gmail.com; helo=mail-yw1-x112b.google.com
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

On Thu, Dec 03, 2026 at 02:01:20PM -0800, Jonathan Cameron wrote:
> Each feature can return various information beyond simply current feature
> value.  The emulation was claiming support for requesting default values
> but it has never been implemented.  As a minimal fix stop claiming that
> support.
> 
Per r4.0, default selection is 1 for these features:

  Table 8-294, sPPR:           "Bit[5]: 1 (Default Selection Supported)"
  Table 8-297, hPPR:           "Bit[5]: 1 (Default Selection Supported)"
  Table 8-300, Memory Sparing: "Bit[5]: 1 (Default Selection Supported)"
  Table 8-388, Patrol Scrub:   "Bit[5]: 1 (Default Selection Supported)"
  Table 8-391, DDR5 ECS:       "Bit[5]: 1 (Default Selection Supported)"

Given default selection is mandatory, maybe mention in commit message that
this is a known deviation. Or I can spend some tokens to add default
selection?

Thanks,
Anisa
> Fixes: 5e5a86bab830 ("hw/cxl: Add support for Maintenance command and Post Package Repair (PPR)")
> Fixes: da5cafdc4ddd ("hw/cxl: Add emulation for memory sparing control feature")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 18 ++++++------------
>  1 file changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 49e25ee1f0..d443ebb0da 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1452,8 +1452,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSoftPPRReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSoftPPRWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                              CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPPR_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPPR_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1468,8 +1467,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemHardPPRReadAttrs),
>                  .set_feat_size = sizeof(CXLMemHardPPRWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                              CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_HPPR_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_HPPR_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1514,8 +1512,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSparingReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1530,8 +1527,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSparingReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1546,8 +1542,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSparingReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1562,8 +1557,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSparingReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> -- 
> 2.43.0
> 

