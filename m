Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37FA606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=YapXsE+D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=4j//4DujZ8oJJnJESwNTq7e+ArvhHT0j3833mXIMHL0=; b=YapXsE+DCY/g1kC+Qbv2rE
	NwXiU6SxPbzlmp/5lUD29g+7cmWojf0EqBv9ST77+y37lkpZvDeoKgRNS5QS398+Jhp5gdHifEn5d
	JeKzY1TQnr7/A+EYp2dx4MCbV06FTnp2RQxcFfEM8MpLelpQzizSuuPh77mBnaSCYriO9zvBj5S6l
	mG/QNbStqUbwSvWcZ6+Shr1wb9z7Fn8Cjf5mTuSK2XVDv3c10AVEdVmZZkayOU4LSibcrOmZuM+Ha
	RfXn6NiGfqUuV/PSxrv2l/1kG5VTeeUvdotrWM3MUszCtBzJUlLx+49xM69mrG614E2WLv0ZpEATV
	32YMp3b9XiiA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMHu-0003e4-Fk; Wed, 09 Dec 2026 13:21:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHs-0003bw-I1
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:08 -0500
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHp-0003Jt-TN
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:08 -0500
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso10401215e9.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840464; x=1797445264;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4j//4DujZ8oJJnJESwNTq7e+ArvhHT0j3833mXIMHL0=;
 b=pbaDjK7keZL9fHQnTDEAjSz3qfis0ugPSarFsCcm6Y8L/4N/MYi1Kub2UHnfw6TpxF
 gGky/4L7pPWbbxVZ0vtPkas1q3x3cGqk2fH+LEnIk+SeiKsH3by+ZOui3gvX7UIOPijq
 qJu4lfglTXAWa+jnlmR3d4qxnhvDLMSKvI88isFClXCj06Kn2A6S8mr2tECHEOIdvvsz
 UJrQ4fcbe57tv0UszjyoTht8TLKuHBfGTFYAldg8CLMaZyUlADBp8iw4xDfvU5ibtt0v
 eEI65gDG404s8C4UlwUnPINX9VeOyw0IQh0qR7BP/9kYRtApyUiVTHAuMbqrN57FD8w0
 eL/A==
X-Forwarded-Encrypted: i=1;
 AL+hErHsz3MU3llwFkvp8GjM/xjyc76UZnqcjKPqucAiLsfRz/0UOJs8bPu5QPPkGMBj/cY1ngY6TdQG/y5F@nongnu.org
X-Gm-Message-State: APuU4Z8YvNaGx2fTHM3t90H1kkr3qZb4sn+yyQfwJsGbnRUvQhtOOX84
 U6Mc84lvEsHL+7ye+oj1vFS6IKtj8zNatZWoCxmi6H2usV+/m0rB72tU
X-Gm-Gg: AZFdTZeHkU1Dvt0kY4MvtNtxFCdPyHNZHmsT3Ew15nLeqi4rd0bp7szC920xEb48t83
 l2GJDRUAPedBfDAe/fBv8mpbkQ1PrfJojSKr8hhYzB5CDuDVJ0qTSlPHe5jYAMpQdMElPO6HBOM
 TrJEqnTEmv3XpXA69iHsnSGC2kM9Nstmd9J447dFpPBVDmfyMRqeanHYz2N4FBqfIEIlqdDDctY
 Iob/nbQw2QAdRIeuOOWgx9O9kuIMUuQCOMcGSd1IpRZ1XmNTt9lGMy+sdiL/2ifZkWKCYQxKUds
 s6mxi2p/TmSTIuwApPIMG7+GlQm6+TryrezQCVegGoKJev3wUJqpnPEtcVDh53zZ/cMqB08mnOK
 7+LDd31gvGd8g4mmzFxERJaLe3lPrbMFBus1RLLJ/br7fVxlZPMpt0mG4DIMaOY6qnPgyHmdnB5
 r850eD1JdEkxDgs/VOm8pBj0vJk/s/obxqAJk15lD0SQyaWAbqy5770GPJPwr5mnkghRSG3rw74
 CtGRugM6/Wff8qk7wKd9MzaFKC3MdyvdYqoJwI1jX67XwNY99HMwLpEEJfpR9t5aBE+klt/hjN2
 58bQOk38CblWjEemPHwGdil7P2IZZd/y5q3XIClHKeAVNEKRlPaXS75D/s2Shuw=
X-Received: by 2002:a05:600c:3114:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bc0ed14be8mr72188255e9.6.1796840464253; 
 Wed, 09 Dec 2026 10:21:04 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f1cca7esm50676285e9.2.2026.12.09.10.21.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:03 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 04/27] hw/gpio/pca9552.c: move LED chip autoincrement
 warning to pca955x_autoinc()
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.533986000.40792.17@free.fr>
In-Reply-To: <20261208170322.2021845-5-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-5-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.42; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f42.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:01 +0000, Mark Cave-Ayland wrote:
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>

Please explain why the warning is moved:
presumably so a later patch can turn autoinc into a per-class hook and
drop has_led_support?

> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index bde9b80ec6..3808de3995 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -281,6 +281,22 @@ static void pca955x_autoinc(PCA95xxState *s)
>          return;
>      }
>  
> +    /*
> +     * From the Specs:
> +     *
> +     *     Important Note: When a Read sequence is initiated and the
> +     *     AI bit is set to Logic Level 1, the Read Sequence MUST
> +     *     start by a register different from 0.
> +     *
> +     * I don't know what should be done in this case, so throw an
> +     * error.
> +     */
> +    if (s->pointer == PCA9552_AUTOINC) {

pca955x_autoinc() is called from pca955x_send() as well as
pca955x_recv(). The datasheet note quoted above only applies to read
sequences. A normal write sequence that starts at register 0 with AI set
(command 0x10) will now log a spurious LOG_GUEST_ERROR.

> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: Autoincrement read starting with register 0\n",

nit: After the move, __func__ reports pca955x_autoinc instead of
pca955x_recv, which is less helpful to anyone reading the guest-error
log.

This patch changes behaviour. pca955x_autoinc() is called from
pca955x_send(), so the "read starting with register 0" warning also
applies to writes.

Emmanuel.

