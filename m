Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE935606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BN/7c9aI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ9BV-00047h-13; Thu, 03 Dec 2026 10:57:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9BR-00047E-ES
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:57:21 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9BP-0002RI-JX
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:57:21 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb845433b8so58185e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313438; x=1796918238; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=42zpit4DbTDzfILUBNE+UdmAns0wnwuQhJVkCOnzwTY=;
 b=BN/7c9aIrKzNBNeEGnt3Hf8sG68DV0O7wYw8PeBv3scu7tY3gzqFx9ELbl8DIZ0V/G
 /zXsS9lNLAPtKeHNPNQMp0KYmdZ7XTSxJinmRNPGoXGxdIax5ypfkoKVopup0eMW1q4T
 flLJDTfsoO2Oz9jpXV2OwQjgCM3TQdEXr1Baf6SoHaZDzL3eXPBZYeCgLxGpDo4xfFWp
 di2gie5+HNpDn714P8+1EAZ6+ZtefXBqnkv2YdFSWsQv9AFKHKKsTjlg+Opjmq9TH7vT
 FsWbH6owfrN5uChYtOskmONwaVy1h0jaQzr/760384/EmyfqCjFliv3Y5N7zZLjQ04sO
 ZIYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313438; x=1796918238;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=42zpit4DbTDzfILUBNE+UdmAns0wnwuQhJVkCOnzwTY=;
 b=qZgnQ955mMhnr5uH2GX9m/0GeWWg7EpB5xwpWUjLwTeWCbZ4HdSziB5iiONBrvvMYL
 2EQ7C4emlVUVgEn4Nl45hCOJPdcuUJYlPhgirJgN8Uzd1/+Fklle6LpAWogS/MXF5zaW
 t5hEAdseE4IW5ugzLmwZnu1kZ8kMF8dSdprO5fHVzKZflXO+jEqegBHRJCSbU5VtL1xI
 NoMMp72y6Cqs0RisFLXsiq67eaQvh7tw4F4oWZRLBPNOCLHOI2fYhMKCkNvatOwddnEw
 SqzYRlm48jXlVuUZ5inPoRlY/TtWVp5mP5RX8PdA7D+/3lrvTbS3ier2BYOCnhlqYIRw
 8fcw==
X-Forwarded-Encrypted: i=1;
 AL+hErHlPyjdQYE0jQW+nqxBc1O+PVIrXNeZGXKE7CA2n938xTPt+We50Ukj6a1RHYRSZxt15xIwXWTh1UAS@nongnu.org
X-Gm-Message-State: APuU4Z9fuPjRZsp2sjXcVAWEaQ3DtPrlSudX23kXU9OEXGxT1h0KzzVZ
 0BUzuw5zRKBrJN/rwGQFCZeZJzgIA+eWuoTJAKD4vs/ePRjAwAqitOOlfOw8jR1LRg==
X-Gm-Gg: AZFdTZehkVPNvsZIvIY/0pJvct+LbkaASB3mUrJg9cyQ8Z6XldJqx8U/H6jH407+gEV
 gIIHwaUoCoDrB8/HwdK8zSC1T5v6xGuD2aNRVNGuO4o01U8zppHxruJ1tW/lRnb54nCNv36hTi6
 ckzq7I7wCKkN7gF941NQ/adLyB8INbe7//MCrQt2yBQ6phXe1AgEpg9akWCPQKHN0TWQlOVCAI0
 Wbu7kGGM3HRU78E1UNv20IgccuJJA6Y3RwhC3+De9AeXpPANF6pk0pvo3EXuiPGfEVkwm6b4GpN
 yVJjoXYv1rK2yR+UwXEyJ5TBM+HjpAnhhzOz9PeQaKz02WwSgqqSO/W/7AQN7t1aAVN+PQ+H4Zp
 UH510GC5MhbLagEBePK9teK+9ABNqdGw3o0hA/ztX278CaZa+0YcmRGnzn60RuiA1bk0iE2vBnK
 UQres11Fwfd/LXuW/k4qvVc0ZTlB6Bu8enKp30EsFBF0EVGrlZv2Wc8UoPSxBAO8jx2OYQi61yO
 8coLdLq1K3hKmywGH5Y2mR+sKafy9OabQVwaFhlV8qgF+WWDDqfY9eqrrIZDlOxPE9/14pfr1P1
 /KRamg+4oVswj7PQx6ORdTISUfY+pgdZCJ9bBg8PIOewyDxl9gjUXun8iZGejA3uA2WmEA==
X-Received: by 2002:a05:600c:a5a9:b0:49f:ddcf:45b7 with SMTP id
 5b1f17b1804b1-4bbe1eeb4e8mr557605e9.10.1796313437503; 
 Thu, 03 Dec 2026 07:57:17 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm86674015e9.5.2026.12.03.07.57.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:57:16 -0800 (PST)
Date: Thu, 3 Dec 2026 15:57:13 +0000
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
Subject: Re: [PATCH v6 19/35] hw/arm/smmuv3: Keep accelerated invalidation
 Non-secure-only
Message-ID: <axGRWbjBIhjYm50k@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=smostafa@google.com; helo=mail-wm1-x332.google.com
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
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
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

IIUC, the accel mode (smmuv3_accel_install_ste()) only runs with KVM
and the secure stuff(SMMUv3, memory) would only be used with TCG so
that condition should never happen and this patch can be dropped.

Thanks,
Mostafa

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

