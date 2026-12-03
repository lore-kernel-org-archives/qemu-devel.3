Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9268C606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T4vAAuSG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ9CE-0004Wd-8T; Thu, 03 Dec 2026 10:58:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9CB-0004Vy-Ug
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:58:07 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9CA-0002Yi-DV
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:58:07 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb6860f867so64525e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313485; x=1796918285; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gDEjRi5x8cqAJdE6arPJnc0ecG6a+nuC8K42DbwGB2k=;
 b=T4vAAuSGddE1YCycyBdWh/v5UdWz/ETV/GDDy5ZEPIaVFRCiIcLQDysXhJjnS5e58T
 SHP9Yu9Fo2y/Vzcqaw0NFChsCLXVAirBSnEHAKehByfnsGECAXsZr/lT/lmkNZwwc7By
 aus+WIQwCwK4ek/c6v6xf25f3bDak5hXynam4CIF3av95jSvHMlhP3MK0brc0wMSFhmQ
 JEoc9jgrl/XTvTOwqCr08g8hb5GhbmSXci9Km0aLFeE5n78xRt48HP7oW/1fUe3b5T+b
 D41WIxRNXEWOtgaA70pYiczd8V7u4Kl5hKFr2CA3TKBtHAGzfUOP+lSqny9c4UxPqFjg
 TOZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313485; x=1796918285;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gDEjRi5x8cqAJdE6arPJnc0ecG6a+nuC8K42DbwGB2k=;
 b=imA8y34Tyaf8pqxa+utniQxipdOT96DLgZtPjyiJnaa37LNpyVHdabBniZrPzv6p/7
 Raj12HZd5AP3ckRmrT++k+r7dFYAz7iOGgKn8KWs0jtTQtvzJlMQtmU8/yoiyKipzR0E
 gWQvDLxf0o5eyO0bylo/bVP36ZaG5WQ9H0EOgK3t2ckOL3Q/aK8UGNXuhwUE6PzzHioO
 KRfp8/ClEsmX1STINJp9ysVY02afNnYcNBywlaeL7H/+eI02t3eHphevlNbrF9BNT3b2
 Imsaw14vpu3MHXY32ewxNvLJdX+0KIjLNz0axEsPQ0kgkSj9jiIHpEvtB5bVwlXb4ibr
 A5Fw==
X-Forwarded-Encrypted: i=1;
 AL+hErFwPJZEq17DcRbQ7qDaT19Un7NdfNojabX9k1Xf1omLVkw/NjFIOrzEvZp7eJtGare0P3E8Txqqv2t/@nongnu.org
X-Gm-Message-State: APuU4Z9eVqeN5j91whjuv906ijjQyNU5E3vnHyw/nXL5QB7AJEpXkxup
 2Iq+H9pc8bEfFU2Z9U4Vi6dlzdLSWyI+09B77jmRMZq/Jdifx25jnuRouaN4QlT3pg==
X-Gm-Gg: AZFdTZfNBB1CT9PW1l0Mjx+N5qNbvt9yjGFkb2/tasK6FLosKCiYGE0Tbl6i+uUZvTZ
 5LwFNTZUWCSI9uXuIohO0Yb0wS9ZvFstvoc/JOTtzSToKxG/H4YdoGNxeNTYFYXj4CTAD5D2r1s
 encnQEymDv0k9DqxKN5dAvcBffLvE3lvglWUzDibMvV2kJYqM1tTM8P6eMqR/2ckZkpSW9lBmXr
 NhaVZMVGhNH9nvAth+tT4ZHl2zh6RWvd18HvZ6e67Ffmt4iMTVPGJ0toThxx3yvrTr4CitnzZJE
 XFiKH9tohV6b/IG6lolCdy1Z5Z66scUF/wa86nVd7cotkrOxqJB2PmvRwPergZ2Je8roRRvALSZ
 8atOnhiutEUsLYAv6Oi1n1bg3lrch64q+6J/oTlU5ykibjGRcZNmsuiPcjgyre9UBhkpuElSFOS
 2WZ8tymnRJnQzzLbQ20rSzDaZcw2xrqI8BiD/+CCela1XZW1ED41E8IytE25Z2evubIai7oxmk7
 x8j4JwO5G0XU+hQbeJ70Czu9TacYUW1FaxEtDitz8egUc/DHgGEwkQCan6WWNnjb8xNZaayBbAL
 XBkZBbOeHhPFfAQ1yPYFlcdfLSW60rnSnoDxvqCQjToz93S/Y1zR7zCqxRQNtSdcpxrpDw==
X-Received: by 2002:a05:600d:18:b0:4a1:e368:cbf7 with SMTP id
 5b1f17b1804b1-4bbe2502f9emr919405e9.0.1796313484665; 
 Thu, 03 Dec 2026 07:58:04 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0032819sm77869155e9.3.2026.12.03.07.58.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:58:04 -0800 (PST)
Date: Thu, 3 Dec 2026 15:58:00 +0000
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
Subject: Re: [PATCH v6 20/35] hw/arm/smmuv3: Fix ATC invalidation command
 checks
Message-ID: <axGRiAswqP2DSflz@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161915.3647430-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161915.3647430-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=smostafa@google.com; helo=mail-wm1-x331.google.com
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

On Sun, Nov 15, 2026 at 12:19:15AM +0800, Tao Tang wrote:
> Report CERROR_ILL for CMD_ATC_INV when SMMU_IDR0.ATS is zero, before
> checking the target SID or whether the issuing interface is enabled.
> 
> When ATS is advertised, ignore the command if SMMUEN is clear in the
> issuing command queue's register bank, as required by IHI 0070G.b,
> section 4.5.1. Use the queue's sec_sid for this check while retaining
> the Non-secure target for both Non-secure and Secure command queues.
> 
> Fixes: dadd1a0809b1 ("hw/arm/smmuv3: Queue helpers")
> Fixes: f7f5013a55a3 ("hw/arm/smmuv3-accel: Add support for ATS")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>

I think this kind of pre-existing issues should be sent separately t
make the series smaller and also ATS is not advertised with TCG, but no strong
opinion:

Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  hw/arm/smmuv3.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 98e45e33082..716520d5eb8 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1669,9 +1669,20 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              break;
>          case SMMU_CMD_ATC_INV:
>          {
> -            SMMUDevice *sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
> +            SMMUDevice *sdev;
>  
> -            if (!sdev || !smmuv3_ats_enabled(s)) {
> +            if (!smmuv3_ats_enabled(s)) {
> +                cmd_error = SMMU_CERROR_ILL;
> +                break;
> +            }
> +
> +            /* Check SMMUEN for the issuing command queue's security state. */
> +            if (!smmu_enabled(s, sec_sid)) {
> +                break;
> +            }
> +
> +            sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
> +            if (!sdev) {
>                  trace_smmuv3_unhandled_cmd(type);
>                  break;
>              }
> -- 
> 2.34.1
> 

