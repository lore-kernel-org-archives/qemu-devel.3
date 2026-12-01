Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AD8606A32A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hHDyP4h2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOcn-0008Au-E4; Tue, 01 Dec 2026 09:14:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYOcl-00089T-AT
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:14:27 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYOci-0005Xe-Ht
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:14:27 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so71818785e9.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796134463; x=1796739263; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IlG6NQDMGQ+xHW0UEg8BX7tTGECoH83nS+aDeaDh5kU=;
 b=hHDyP4h2R3MvA5pL09L2GmZkh/072bsAuX/O7OefNioroDyTDq8bK55vXNZOmEECDi
 ERL3FVYMGM3o5izBRITn8rg9BR/V7ap869M/aoIDghGwsPlNSyXOd3bnLtOCIeDVVuNx
 ZRmuqHPt8iE1Uu/0lPcAqQMlUjz/g2YJNq4iIgWvhkiA5h1RtSKIGdYe7EU0F8Mh7enB
 rIRc2JixbgJ09wurpLSEt504HTh1FeIQ27RY4dbdS+5B90z1OpNvfWCFN/redWQQrD4V
 7LlVpktiv+D7VpBxfu+ARKA5sjZbsKAg0dYXcvpUUjfMJeJQMRp7m1DJAfgWM0eueWRU
 l+Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134463; x=1796739263;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IlG6NQDMGQ+xHW0UEg8BX7tTGECoH83nS+aDeaDh5kU=;
 b=MYW/9+iUq6NrNw6BfFofAUPNkCLZx7Z4z6FtMnksKN46gPXEEc/WmZZ0zkJadrQKOc
 WcZttBzVRXHrD0ksXVQi1hgNdjDxAhi5Ep9BR3sOXUJWbIvCtz9SfLZ+W6p5KmmoUIhN
 2uMp36mb8YWPPc8mMXCqiskaUTviuJznA763rFHClazCz6xP0BQSXk4Sb+b6uWvBJPYE
 8QV7mxl3KTL2rKwV9oKkazn+EpRrW6NficbFeO1B4XivWfO60eu1dIAloxIP1p0VLbNS
 UOn19bKhjZz4EzoQYhsNgS38zAv8rqt8sTI3y017mGbPir0CexzAHnj0/e4cRss/6Iat
 b0Qg==
X-Forwarded-Encrypted: i=1;
 AL+hErFLOe5OCyIrelMLQ41/pwRvY6DzMkM5wceBgxtyPuQlb4rr/m2LHYMoWzBljwMlry5tdXSfZjEStYuZ@nongnu.org
X-Gm-Message-State: APuU4Z9YMt34XTuhSDlizgntUcLYn3f0NGXnyMkkL/eqM8nLFzrU2qSY
 jLljN0zwo2yuVw4j/03ajdkwk2vFYcGEFGIXWMRT1vELy53UiVgvAUJtyMIu4v0Ks+s=
X-Gm-Gg: AZFdTZdIkRrmibQBCpypPVi4vLe6at9y0/0CRvKMCou21GbqmYtSCbjt6CfdqSEsW6/
 2dpmiol6FdhwpLXevJDiW7vQPuRt32Q44LJCCDql3nJHRHEJUyHpR/QnQyg7UVPf69Y1J8M07nu
 LyTLXk2Metcyzb4nsYpTwBYGVe/pHSNBcCPfLqIr78aHiUh60NixM6LAC84uYBhlCWD6OwXjynP
 JsFXqqREgG2Wfac1K3gK/d9uE10xXhV0pFDEBvXEyv9EVNEgDDzKBH6Yg7uEPidCeAWvF6XneoF
 H2sgQqgmK0MS7QeT601hDhcejw3tCOHzrcXLspwX0bAWEAHjucUkfrLJn5rt0EQFeY4eUNHyVTX
 7a7h7mrX7qmsl9gdrBRd1d/yUOfTeZnvQJNxcSjxwAxmL5hlvTRAjJg3kRcKeULTb/D71Sdr7No
 rEt/bLD9jXhEI67RRhuB3wmw42mt5v3GwgBmudHcA13rKA6+/BlVSWYQ2ECKE1SNXTAmFc7tdsy
 98vmvT+db1gU739ZX0V9nUaUwvdjn1kKl/UcYFrhjc9yPqOMqtsZ03nbo9FVa2xhBV5jlm8ET7R
 h3uDA3oZhxSK/NeVXaD7M12eTHAvkZ0=
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id
 5b1f17b1804b1-4bb8880fe46mr737075815e9.11.1796134462590; 
 Tue, 01 Dec 2026 06:14:22 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:98ce:7668:4de0:ee9c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442995sm1074192905e9.2.2026.12.01.06.14.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:14:22 -0800 (PST)
Date: Tue, 1 Dec 2026 14:14:20 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>
Subject: Re: [PATCH v6 19/35] hw/arm/smmuv3: Keep accelerated invalidation
 Non-secure-only
Message-ID: <aw7WPMIoIprOyJOr@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:17:53AM +0800, Tao Tang wrote:
> The accelerated backend supports only the Non-secure programming
> interface. Filter configuration and TLB invalidations by their target
> SEC_SID in the command handlers before calling the backend. Keep the
> backend APIs unchanged.
> 
> A legal ATC invalidation still targets Non-secure streams when issued
> from a Secure command queue. Continue forwarding Non-secure stage-1
> CMD_TLBI_NH_ALL to the host.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  hw/arm/smmuv3.c | 21 ++++++++++++++-------
>  1 file changed, 14 insertions(+), 7 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 93d5b900806..98e45e33082 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1493,7 +1493,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              }
>  
>              trace_smmuv3_cmdq_cfgi_ste(sec_sid, ssec, sid);
> -            if (!smmuv3_accel_install_ste(s, sdev, sid, errp)) {
> +            if (ssec == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_install_ste(s, sdev, sid, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1513,7 +1514,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>  
>              trace_smmuv3_cmdq_cfgi_ste_range(sec_sid, ssec,
>                                               sid_range.start, sid_range.end);
> -            if (!smmuv3_accel_install_ste_range(s, &sid_range, errp)) {
> +            if (ssec == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_install_ste_range(s, &sid_range, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1541,7 +1543,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>  
>              trace_smmuv3_cmdq_cfgi_cd(sec_sid, ssec, sid);
>              smmuv3_flush_config_by_sec_sid(sdev, ssec);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, sdev, errp)) {
> +            if (ssec == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, sdev, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1568,7 +1571,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              trace_smmuv3_cmdq_tlbi_nh_asid(sec_sid, asid);
>              smmuv3_inv_notifiers_all(bs, sec_sid);
>              smmu_iotlb_inv_asid_vmid(bs, asid, vmid, sec_sid);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +            if (sec_sid == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1596,7 +1600,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              trace_smmuv3_cmdq_tlbi_nh(sec_sid, vmid);
>              smmuv3_inv_notifiers_all(bs, sec_sid);
>              smmu_iotlb_inv_by_sec_sid(bs, sec_sid);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +            if (sec_sid == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1616,7 +1621,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              trace_smmuv3_cmdq_tlbi_nsnh(sec_sid, target_sec_sid);
>              smmuv3_inv_notifiers_all(bs, target_sec_sid);
>              smmu_iotlb_inv_by_sec_sid(bs, target_sec_sid);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +            if (target_sec_sid == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1630,7 +1636,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              }
>              smmuv3_range_inval(bs, &cmd, SMMU_STAGE_1, sec_sid,
>                                 queue_stage2_supported);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +            if (sec_sid == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> -- 
> 2.34.1
> 

Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>


