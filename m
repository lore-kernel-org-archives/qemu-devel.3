Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0DD606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dGoQSdnh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ92Z-0004Ac-C2; Thu, 03 Dec 2026 10:48:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ92S-00044Z-JQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:48:05 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ92P-0003nt-F8
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:48:04 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb6860f867so63135e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796312880; x=1796917680; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RipT0WgjTjOLDrabchMIEuTieJdCNl2B9PqZ3GQf1OE=;
 b=dGoQSdnh+c6NPBG4YMeu+WSg50veVaV/cP8zXf7dZtHKN7Yqug6Ksw+4Mz/llssKLJ
 3mvS7PmGGXZu7zZzfEGzvtUDwMg/NkbHJVnBXyNQWlX2QT+G4Zn8oIPPkOBjuYTLxZiG
 tlpK+ZCVISV8n58/FQINj+lmek2G/M0zeqP4kjtENI2TM/rea4BJkbOGEelTXCq5HljG
 +kBCaIXm5nrAlZHwFSpuRrQZHxue1AkeHxDIc5M+KVwTz7yjWDcyv3xBhtoFz0+NmAoz
 b2r2sJUPHGdlFSHw8lYvtZxzS/euwz9AAhkgjg1Xu4UTX4xwUkmff3zMNRocM7tIxUSs
 wl+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796312880; x=1796917680;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RipT0WgjTjOLDrabchMIEuTieJdCNl2B9PqZ3GQf1OE=;
 b=ZLrH5I+mxA7sDRlHJTKm5cu8xxKLhg4idk8SQFg0W3BHVdbNtYtdBoLL3fK7aZ4oQx
 f80JmSFVbK6UhAz9MIw/eoo423KTcOEHKrpbAY8kWw6yS4OQ/ssCfPM2di900z+2KeAj
 OQmU+Tn0gaSswwta6av7eUZZcNWmIG9RL/FxBCy+XHpZOefckmFOqjHSXepPEFvmY5Iz
 CRRzX27pFeCJPtvGTQyMMvGMJ8GW8RcbwaSryAElMbf9/FIxKR2jZpLTm4UAV0oFZJKw
 BFC0/iCSUqtRvPtTJVAoDElsa18lf6XUU+8zBVFDq3rkOhIC0kdQH6H5k9Waj2UCDTqM
 mGGw==
X-Forwarded-Encrypted: i=1;
 AL+hErHnrmjrqt5/A2K4TuBADeKJYAqtA5otGT3HVE94+g8ci6SfbNDTEyo/nPRgK101+om2yMvUcHE1EdSH@nongnu.org
X-Gm-Message-State: APuU4Z8bNYpx/erAtBjntw9c95RXxcB59w1E9DiawdEHGxQGl0IYFiY3
 FKto1VKHLzKWbJYuMjA4QbpimR6NbGzgzy7xWiKo9aBFWF8KwNO61cwup/GrI0e3zA==
X-Gm-Gg: AZFdTZejYUSs8ajhIMUqQ5kJdM4XWF2UXPXiYQY5zTCJgFCUnvAruRuG595WwpOvjj8
 X9jSXJxa8oY2V89AMYkJUgNIRPrC2+7xwR+YMF81/+/6H8uCJyP8/yzd3vWIpVPbaR12OJJlbo2
 4W21LGJ8ScI/lesmd+yXTDoJFwVvWHS9MoyxAIKFYqgkfWfDuHVurETWiMWa8X3ERblKbWIMmwM
 N8oQDBWRPpbOm6xVMcvNAOBevgbOnfkQLUCTrkEZXRcMUMBCkt0Yg2UsJPEmwgArNorT3VII6sb
 52W+otHdTv0dJnwI+0lOi79RNFxXxKm2z5CmMZUdeUKwbIdDtZTW1rXTQBDJdpOubmBSarAuH/E
 czmivhL2ZJgzaakhWOgyGXhaWAAb4CSqqZFihBZ0+NBQ3Fhsev3jarnvQvnMzZOyGe8+6Tz/dKo
 DvACteCasmfHt7fKks90UWB1N9m8d/KMk2az8GbTW/7JtIeHGOyMzxqzMNvuf2Hg1PoDqkX84O+
 WE1sSxyO8lQvdc7JmhFmqrY98peWGpftInlKI9dO+zmVVqwB6G9aKHMn9cLCXYCsKQ9F3H3f+A1
 WA90f3G53bUtYSFMOqWV11ylCo9ohJBDCzYD/UO94fhUnWe74pPA2sMH14wPCNk/kUs9VYSsxi3
 w1p2jB5bL50EpjSA=
X-Received: by 2002:a05:600d:8643:10b0:4b6:c939:3bfe with SMTP id
 5b1f17b1804b1-4bbe1ebcfdfmr603695e9.8.1796312879450; 
 Thu, 03 Dec 2026 07:47:59 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0070470sm87478225e9.14.2026.12.03.07.47.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:47:58 -0800 (PST)
Date: Thu, 3 Dec 2026 15:47:55 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 07/35] hw/arm/smmuv3: Reject Secure STEs with stage-2
 enabled
Message-ID: <axGPK7k0eDAIRkoz@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161615.3642821-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161615.3642821-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=smostafa@google.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.099, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:16:15AM +0800, Tao Tang wrote:
> Pass sec_sid into decode_ste() and treat a Secure STE that enables stage-2
> translation as an illegal STE.
> 
> The current model does not implement Secure stage-2 translation, so reject
> Secure STE configurations that enable stage 2 and report BAD_STE. This
> restriction can be relaxed when SEL2 and Secure stage-2 support are
> implemented.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  hw/arm/smmuv3.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 06684f07242..a5210d845a3 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -596,7 +596,7 @@ static void decode_ste_config(SMMUTransCfg *cfg, uint32_t config)
>  
>  /* Returns < 0 in case of invalid STE, 0 otherwise */
>  static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
> -                      STE *ste, SMMUEventInfo *event)
> +                      STE *ste, SMMUEventInfo *event, SMMUSecSID sec_sid)
>  {
>      uint32_t config;
>      /* OAS field only presents on NS-IDR5 so we use hardcoded SMMU_SEC_SID_NS */
> @@ -650,6 +650,11 @@ static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>          if (ret) {
>              goto bad_ste;
>          }
> +
> +        /* The model does not support Secure stage-2 translation. */
> +        if (sec_sid == SMMU_SEC_SID_S) {
Should that use the new function added in the last patch
smmu_sec_sid_is_secure()?
There are few of those and (sec_sid != SMMU_SEC_SID_NS) in the series
so probably worth converting.

Otherwise,
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

