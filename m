Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66787606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyMWTgoO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeST7-0003cb-8J; Fri, 18 Dec 2026 02:33:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeST1-0003c1-0f
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:33:27 -0500
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeSSz-00050Z-Io
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:33:26 -0500
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c516a192844so247701166b.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 23:33:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797579204; cv=none;
 d=google.com; s=arc-20260327;
 b=M+f3J/RT4livj+39aimwdL4WR/UYpYkIWcN72c3qgkFLaHheLsMpNmGkUyfTmVz+j1
 32xRXu4Tog+uihXVCfSSi3rs+ZmNfzJzpNrzJg+WYfmIhVtfH2uhn73WfBzzzUteEb3T
 11tLOnv5l3lPL2OPVK/5DFaB+rjTZMY//57LL7dGACLBwzv+6nOYELne6nBSiviRNg5O
 AoUdwK1V43BlIWYfAaJj7BrzwT4HzM7ESuyJsSMYE1n4jl9wIXHLX677g+/7AaWNxCLR
 EYWlDQIBVhaDkgh73w1HQ0UF5m/bvR//wqW2YwGJXgECSnQP6CglWiyIkgQopdn0qEOG
 hoHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=dSIUaD5qrLlG/yDZnp8cJhWr5BKWbxF6L2v9szCxpUQ=;
 fh=OEUkzwa+p5DUB2damB4IYDBmDaIgknQwWPrgP/PUYAY=;
 b=MSOsGtbhsa+LmgOTb6GmxBXliMfCl4GU1R8SpL7XSgoIVHtk1BNf8SjW38ZxNxvgsj
 v1gy8J0MdqSAZfDDe3wvG+63tb8wTS9h9n9R6eJtQM9iEdMKK/ZACtCdVUVTxDdxkep2
 jiKKfzJvU8Vy5tBW1o5585uYjbhlU/2fFJfF+N2zGhOUcKspB/qAowBuqUY6fvYFDaJW
 sGaioxiNNOSEJ9iYFBvaQWj5IlYzUXziXioPWBnYZ3GUE/L4+vUoRUHLrFhga/t1OECZ
 cXceqePBhKOMXjjmzHfxLz71UmTqQ/fDxGuhq0o5jC3GahFDNsdihbB6ir7WagyEC03W
 dnnw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797579204; x=1798184004; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dSIUaD5qrLlG/yDZnp8cJhWr5BKWbxF6L2v9szCxpUQ=;
 b=ZyMWTgoO07gtLhKKdlkruZ0FPAU6iky/2y5AATpLG1nRmVg1AWpfrviEtqpN2vOoCt
 IqU4Fe7oXEow19agR4vnGC9uCrlrOT9+KB/ETZmblB+UYzjHkxUHL9JLvKbLFA8jU7yX
 sDOsR6IxNZ6Ark2oWkXHbgSAahb/8c8sr/1h1zPrmTlEaWxvDhUR5i8Viyk2pvjCMgKA
 gTwXqJu05Ek+f6iEunXcl4Sm5cGLs+Yhtvw/ffk3SXBvZB+UoZyOXRPkHyai9FowciRr
 kDvMxbuCznJxSaPyxPZN4Jpmc8JKAhQDUvJ8ADhPShTjKgqbteCuO5pPNseRUT90YeWK
 3pGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797579204; x=1798184004;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dSIUaD5qrLlG/yDZnp8cJhWr5BKWbxF6L2v9szCxpUQ=;
 b=yMcQGhM5Fm6RScNQGuLSds0PtM9NTfgSbIXYyDF4Hn5oA7CX8lOftgUT5jVQxzs6/P
 kxi88BN0GUUOvNd0mEQlAz4bYI+g4iiPBS2nE5h/NKYJ+VcXAdKCfHqZMe0ugRneIy9c
 dfP3iIlcubi/hXplSBNhXMAIstulmt4tCQaYcnsjcmir834IeswcBbalrCGADfwJh+da
 Z2kNiqq33fn9zw2dQsIOauIY2Y1jZK+drGp1AYX19WnMMRWAvCe5yrf5JEDnwOI/zYw/
 tROOOlXz6uPXcM7jrNmVGhlca7cmAkMQJKFQM2l1RINT2YFhvwqQNYjWVJaVoln4k+yK
 mYAg==
X-Gm-Message-State: AB4q+uHP9N3qx2oqXbWvcSdBKbb9rPJs8WykFdD6OI799H73BRjrw6DE
 xeX/cVeERsCtPbY+kFis81UQ73xkPuFL8zm+NrAR34KRVqDDXMe4xWsgz5eKBFzKpQ0Tq9OpuRg
 0sWeSefUV5hKtWz7mG0MsVcJwTTg5KM8=
X-Gm-Gg: AZFdTZdLzO2dIyxsIu1AHHfdsBAXAVsC6XNAIJiVGoAM/yS6R5L3nTY9vidozB3TAL3
 E+FiKt1EQrOcQUTG3yMJ2+F+Bq8Fgb4eWFmyJD9R4ktGDUIWO7RRx9grY6d1krWNDHMvketVeO+
 epzq/FAFoJjE+70Vk1fZAMC1DzQQrONfmR6fh9OKzwIq1pUOXM5MD+s32jSNcnj162lFwGfpU9y
 9oHfImTpqewL9VAyHpwwhUmvlHaN54t8LLGToMQcH5dKh8Mr/ZEXn2PEJ2Nh90yAYhglKN/GpWn
 9tAF7YDWyX/Mf1nBY+a+5DKKS635CeuzqR6CwYaMgHM8w8P1b9jtlyUn0s9Emew5BTW1iQAYeOJ
 jqlNhF/AEKXMG6OJtro/urJmOgyQPhLdg63vVM1YfyHa72gTyLBExu7OHsmxYbRQ+xBiYUIHlIC
 nwnXrQ51GB4IbINVKVL9923swmSUEyYv5/jOE/hKq1x7RpBI+cySEf
X-Received: by 2002:a17:907:72cf:b0:c52:50e2:2028 with SMTP id
 a640c23a62f3a-c56bfc6bdeemr77149966b.44.1797579203583; Thu, 17 Dec 2026
 23:33:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <tencent_D3B0DC3D8FF3EB5737203010C7ED9DA93908@qq.com>
In-Reply-To: <tencent_D3B0DC3D8FF3EB5737203010C7ED9DA93908@qq.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 01:33:11 -0600
X-Gm-Features: Aa3M54p6V0ZL11EaNXWTukQrXQFyFMEg3RirWwdFMVKRottW-th0fY1RI3pxmqw
Message-ID: <CAHDi9tpHTjABp=L-NciXmX=i886942gHZsMDsegR5Pvn63AttQ@mail.gmail.com>
Subject: Re: [PATCH] contrib/plugins/hwprofile: Fix missing output for a
 single device
To: chenjiuliang <2141602904@qq.com>
Cc: qemu-devel@nongnu.org, alex.bennee@linaro.org, 
 pierrick.bouvier@oss.qualcomm.com, erdnaxe@crans.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FREEMAIL_REPLY=1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Hi Chenjiuliang,

Tested this on qemu-system-hexagon (-M virt) with 0, 1, and 2 accessed MMIO
devices:
- 0 devices: header only
- 1 device: header plus the single device row (pl011)
- 2 devices: header plus both device rows

Tested-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

An note: running under LeakSanitizer also surfaced a pre-existing leak in
plugin_exit() (24 bytes for 1 device, 48 bytes for 2 devices) because
g_list_free(it) is called after the while (it) loop has walked it to NULL.
Since that predates this change, I will send a separate patch for it.

Best regards,
Alejandro

El jue, 17 dic 2026 a la(s) 11:28=E2=80=AFp.m., chenjiuliang
(2141602904@qq.com) escribi=C3=B3:
>
> We noticed that hwprofile prints only the header when the guest
> accesses a single device. When the guest accesses a second device,
> the report shows the statistics for both.
>
> Testing showed that the output loop is skipped unless the device
> list contains at least two entries. Check only that the list is
> nonempty so that a single device is also reported.
>
> Fixes: a622d64eea14 ("plugins: new hwprofile plugin")
> AI-used-for: code
> Signed-off-by: chenjiuliang <2141602904@qq.com>
> ---
>  contrib/plugins/hwprofile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/contrib/plugins/hwprofile.c b/contrib/plugins/hwprofile.c
> index 87b0267ffe..f038cfed84 100644
> --- a/contrib/plugins/hwprofile.c
> +++ b/contrib/plugins/hwprofile.c
> @@ -123,7 +123,7 @@ static void plugin_exit(void *p)
>      }
>
>      counts =3D g_hash_table_get_values(devices);
> -    if (counts && g_list_next(counts)) {
> +    if (counts) {
>          GList *it;
>
>          it =3D g_list_sort_with_data(counts, sort_cmp, NULL);
> --
> 2.54.0 (Apple Git-157)
>
>

