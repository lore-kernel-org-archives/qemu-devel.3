Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A328B606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zxqFDlO3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ54f-0001rR-4y; Thu, 03 Dec 2026 06:34:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ54d-0001rA-QD
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:34:03 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ54c-0005a7-67
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:34:03 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so144976625e9.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796297640; x=1796902440; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=e2hwk/FC6BlGWIIuNf4mX+HjWCTQNJ5wREZL3Lo7H7c=;
 b=zxqFDlO3377+YQN8CgsIFqcBFo/UUHwaCACuf5px8tKLRCp94yHHRD82sxkaP5LZBv
 LFY8bqbS3oHcOrTPiuGMqB+v85L/zWPOsqa0hiZ4wnRlEdjIyHnHe7yBF5a0HHYEk3rW
 7NlewhdbM9eTjGM78WEtxbTp68Qn0yhkAykKaMSyzk4wSlHpXpIHixlXjznC8GWfJ8VT
 uSiHdh8VW1v0CJOnLenpQI3E3wRvgqVJ4CSXKWQJG0WLmcdnI9cIn+unyIt8DcgrvDQb
 B4ha8UArNqFj4iYmeAjv31OjzQaLsnGUf5iYdmolup50wWxh11J9v0T6smyB3te3sggm
 9EYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796297640; x=1796902440;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e2hwk/FC6BlGWIIuNf4mX+HjWCTQNJ5wREZL3Lo7H7c=;
 b=jYo1rpYcL7nWmQcmP6VByWfsOVZ5mexO78LhYEO4naDtN8d0d325WoF31IIxjm2CQD
 98SFwFaVF4pJIzMrdwmcfo5/84fEAZ843VaTjOSwJem1HWLwjqMu4QT9PVhc0HSZriW1
 bGgk/hoQwkIXg7t5cyAC6Hk6lYm2W1YxmVZLChIMnS8tpGveXHCqH5v1maE/9LS1R9to
 3RyPZHPDpYUdzBeZN126Cz+9ccxYyCKB9k3GiXNhbA62vJWH5HNNL0eA2ehL+Dzd5nLH
 mgb+JYFDkbz56eNStouDOD6CSPRjZ35f/NLjTt4UBSabONspxVcvSDDqx6vx028Kqxm1
 CAGA==
X-Forwarded-Encrypted: i=1;
 AL+hErEV6FgHewrMEvR1zx5lBdrrCSmtr1pcamvk/M2QlXeUo6eVwOx+3DRUYgnx/Jo1hyS5OxL30aPIP1bN@nongnu.org
X-Gm-Message-State: APuU4Z9As1TlC3mKv634dbuV/4NknTl3k9VFl7T682DWF5aKNmX2paAi
 5oSQbfuC4+XC/tNj7E5YEyFYhgg1659jfN8vfqlVh11pYjZkZUk4zFBYDyUplbZYXd4=
X-Gm-Gg: AZFdTZdEAU9wdXlA1LQMrgj5QXCiafSfGIY5gAzJDHABBFRfmbFsz8hHqMstSpn+Rvo
 2sFAsapTmwf0+zp0KB53+PcdvhTEb9uws9KqWDym+/x8cq8LZT9Z5GcJEnYD3OCNSVjkMAtkwwy
 PeIMUTEnTHc8Pjnupo6DDTlYZHfeQsTtqGfRpDsrX7wNqlTACFTAM2fRs/mUN3toHvile2Z7nZL
 NYC2o3pxo8niveZLedV0VoFtQvDUE+xiv9pX0VyP0olNIJt3sSAO8H8Nxu5xeIpTeAd4NUV11Xy
 Ckchupyhjf0xfJ2pWR6IX62em04/1nkR15gV5us8elKksaFyi+w1fTOVu/lt7GcxgXxAs19U4Jn
 NNdV0pEMiYvhBYGR9bGW06/g3n3boAp7KflCckkEWlynAN/fAGnY8hJgPX1kZaSWJPP+klh8FrI
 wCUh9XTV3c7AaYeAYucFygsgCJqh/Z4eNo9LlBb7Trrp1xWylWMh779yTFDeEFRK65dlTXZlM/B
 5Fax5ukRpfIXWQQgHNmgRbM7gsadIWTqbknY9+8sD6mQTIefbapNVnm2JYcFae7b7/I86S708vn
 ZuA/G45CaZEeYdz4yp0757WdKDDce9Iy/cqCMC849bZ5t3gYG1ASr/qIhoL7X2piWhnadgFUr8L
 gtIeY+cGn0MXMDpleR2DpgsEhjL9FerpnFXYZoSijeEtScm6bOHSFja8xU3I/8ryxT/zw8sJyaT
 YA7xPydOJ84zDsq7tQOyp1jNyjJDwPWZnroIVXazzgaAaFqEi8FdjEk7ewNraOBGpgs/IG
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bb8881fbd2mr856532225e9.28.1796297639940; 
 Thu, 03 Dec 2026 03:33:59 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm70221535e9.5.2026.12.03.03.33.59
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:33:59 -0800 (PST)
Date: Thu, 03 Dec 2026 13:32:28 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 02/77] hw/intc/arm_gicv5: Fix type of "id" in hashtable
 foreach fns
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-3-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-3-peter.maydell@linaro.org>
Message-ID: <tpgw4m.2pwvzj7s2ul5k@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>lpi_cache_get_hppi() and irs_clean_lpi_cache_entry() are both
>functions that we pass to g_hash_table_foreach() to iterate over the
>LPI cache hashtable.  They both get the interrupt ID with "uint64_t
>id = GPOINTER_TO_INT(key)".  This isn't the right type: interrupt IDs
>are 32 bits and the gicv5 code uses uint32_t for them as a general
>rule.  The use of uint64_t here has no harmful effects, but we should
>use uint32_t as it matches both how the hash key was set and how we
>use the variable within these functions.

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---
> hw/intc/arm_gicv5.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
>diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
>index 5a923eae6cf..28ef3e71e3f 100644
>--- a/hw/intc/arm_gicv5.c
>+++ b/hw/intc/arm_gicv5.c
>@@ -389,7 +389,7 @@ typedef struct GetHPPIUserData {
> 
> static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
> {
>-    uint64_t id = GPOINTER_TO_INT(key);
>+    uint32_t id = GPOINTER_TO_INT(key);
>     uint32_t l2_iste = GPOINTER_TO_INT(value);
>     uint32_t prio, iaffid;
>     GetHPPIUserData *ud = user_data;
>@@ -1260,7 +1260,7 @@ static gboolean irs_clean_lpi_cache_entry(gpointer key, gpointer value,
>     /* Drop this entry from the LPI cache, writing it back to guest memory. */
>     CleanLPICacheUserData *ud = user_data;
>     hwaddr l2_iste_addr;
>-    uint64_t id = GPOINTER_TO_INT(key);
>+    uint32_t id = GPOINTER_TO_INT(key);
>     uint32_t l2_iste = GPOINTER_TO_INT(value);
> 
>     if (!get_l2_iste_addr(ud->cs, ud->cfg, id, &l2_iste_addr) ||
>-- 
>2.43.0
>

