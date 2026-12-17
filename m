Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE558606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwjUZKtT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdzFw-0007nB-Vb; Wed, 16 Dec 2026 19:22:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xdzFv-0007n1-Gl
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 19:21:59 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xdzFt-0003xc-PA
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 19:21:59 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so197808c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 16:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466916; x=1798071716; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ezc4dTXfvRCN74UmTy9Ur5/4NteitGQte4vxu+v8PgE=;
 b=UwjUZKtThY4aG2RijzsqXfDeB42HCLlGg3rplRvkGTL5IxiEKd+L331rT5ivjYPvci
 qVvDybjQSyqhHPdusw0XrFpt/Lf6N7Ss2zJ+wSdN+0E+7AnrvR8pYEYIHlEZqeU5cVBz
 SFmNnAQLsFLaNDZpmr/YNjgEb3j7O+uUjK7WtPEP4bPIhvjIsEU/K7Onup7iDNg9jqYP
 uoicm4ZkwkYHOS8pCQokutrvlyWwdDCXHJffrVg681qf9ovbm9r3q8vGbA69YVG4h7V5
 uEsUzAlU4lEI7ht3r/IS7MFa0gmFuqn/qtCwlre9XNBUJLC+RwYg06Sb1kzZch9rgqoN
 60bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466916; x=1798071716;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ezc4dTXfvRCN74UmTy9Ur5/4NteitGQte4vxu+v8PgE=;
 b=x3lVjz94ZJAwlU/C1nQkXGQug7spYme1xnODfZqzsO01So/vM2MzEJwXbDJ/PszeW+
 0nxoHU4u039Gm00Rk45FKFObe3vdUcdjZY8TeSlXy/PnWXyuqAWtim0XsA+jNub95AzJ
 jOmkUKyhVAhHbrX8Fadt3bNIaYL+aYZaolJxx+b4mVDUK2XPBC8CqwmAta+lwSOdbE6G
 lEaSyb3zW9NQi8OY3LZ4wTa38Dng8z7u/v9oPTQ+PpCAAo4hDqiRqZYxt8w4abrVFv/N
 Ht9uU34x+jjnmRSOVnah9raBewektnLKz6fJd6tFemYBu2m2HffE3C8Pe6jzfDUBKJv9
 OKSA==
X-Forwarded-Encrypted: i=1;
 AL+hErFS86A3zM9V7ikMFptSRnidGmrw9N+lleCar0eR2UixjWLCSXjDKarzxurAOlTdgBJJ4DW9NbivfxDH@nongnu.org
X-Gm-Message-State: AB4q+uGEdZtMt/wfdUUq6tVTYUF2YXVJwDixMOosT3vo56ir1ysKTyaF
 BXnoVpPqSUJYGwZ72OAKEgPt2114VwSZWJ4GKGOohT0g4YnvJHGDba3XQkxoQxF9
X-Gm-Gg: AZFdTZdNAVSgFs+W0oAvpkIaFhpbErNp+AZafo8cccWaDo0Vpg3+ynOluOHJsJF9Qt4
 J29itfBveuVFAJizd+Y8zRtwzGwkYNpDcm9qDSmFcOJT5BqwU8gFIdvrWEQfgn2qTxlez4skzas
 92k+fD+JCasHelneryAGLcMvv/sC8LIkTsl8k7Nz4vL3ve6cvK4FTsYVIld287Fq8QM2LX5A/zD
 lHhhAgKxQwd4OeRO7pRTEvmpVKmw4cvv6C49V44r+g2kG59H9ogiThZt+JnLCm2Zt2jkV+wJwFu
 VmuFG8C4rcMxBuqLsG5NbPPfTF27/cSzRodJtVeC7fbOk8G3mu6N2aN5yJNcxboam2z2nmrP1yt
 HrP2OJbo4CNO4Pwpsb2KT3DZxDAqWwwcAyH5+ha2sz/gWRV2j7q853gMNGw39tKaoY0QlOpc/9q
 2K/x9V6efEloxcdXnuo+goCh3b+NnZpDxv2ZaFLIOqgOUrCEdSACGzoV3leA7/54UqXubWgPZg2
 hoWeRxrG/V97Cygnq85TNZvbKLLgdgO+8aQ2lK9immyAYSzp+NqI/04d2J9wAbKkISJnUByXR/T
 oFWPC2iyUWAhw2vb7N5nMR986xKzoWwz4BHBqBpUM/UBo279y3Ux9527iJDqwVPqefXd6yYMerP
 bvYbGO7MaQeDdNHXRaioniogS9w==
X-Received: by 2002:a05:7300:aca6:b0:386:acf5:b4b5 with SMTP id
 5a478bee46e88-38a577bd3e8mr4662995eec.23.1797466915573; 
 Wed, 16 Dec 2026 16:21:55 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a3cf81sm15021625eec.20.2026.12.16.16.21.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:21:55 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 17 Dec 2026 09:25:01 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 02/13] hw/cxl: Allow request for Get Supported
 Features starting at index == size.
Message-ID: <ayMr3Xn9C3itzd8y@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-3-jonathan.cameron@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-3-jonathan.cameron@oss.qualcomm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=anisa.su887@gmail.com; helo=mail-dl1-x122c.google.com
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

On Thu, Dec 03, 2026 at 02:01:12PM -0800, Jonathan Cameron wrote:
> The specification specifically rules out greater than size, but not
> equal to it. Today Linux won't hit this as it requests the lot in one
> go.
> 
> Fixes: d88f66741410 ("hw/cxl/cxl-mailbox-utils: Add device patrol scrub control feature")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 1bc3c6757a..ff5cee5230 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1431,7 +1431,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>          return CXL_MBOX_UNSUPPORTED;
>      }
>      if (get_feats_in->count < sizeof(CXLSupportedFeatureHeader) ||
> -        get_feats_in->start_index >= CXL_FEATURE_MAX) {
> +        get_feats_in->start_index > CXL_FEATURE_MAX) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> -- 
> 2.43.0
> 

