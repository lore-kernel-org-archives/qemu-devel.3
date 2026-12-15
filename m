Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3215D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wXcCzuTP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdRqT-00026M-3U; Tue, 15 Dec 2026 07:41:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdRqL-00025k-0o
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:41:21 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdRqH-0007zq-KT
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:41:20 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so491319f8f.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 04:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797338475; x=1797943275; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JHaXjfdmjyV72B1brH2kZvUTSuDyjFlFQ0kvGsDA1Eg=;
 b=wXcCzuTPJXlZ+EnMOMug7FiBjqKyQ0Ds4Jz742QvE6W0PYwnWCry390lr5ntFkIuFQ
 o3cKjl9X4SlO0P1Tc7NX7ds2fVJsq5fp2owrTUtghV5LMpLkEtr8HMRkuVCZ6HZxXipk
 CktpOdFGwnM6hdRWRnbQ1qFrLOoQnJOhq7cgoGc6jE5TFD/ha0C6dJ0YC7+CO1R22aaH
 NNkNOzxKonsPcoOhce8G3eQbRiNWkqGUWpIDlv7Jf5e1Fkger355DzIu4nq0SGfHXIWg
 dN84DNrzmIwYIbP7TW891XOKBhXOtCnsBRCgOrI4uHM2FGcAhCrOwArHp5h7qlhAqn+g
 P51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797338475; x=1797943275;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JHaXjfdmjyV72B1brH2kZvUTSuDyjFlFQ0kvGsDA1Eg=;
 b=AXnxP1JP02+p7JFftzVaEfJWAWEyai66FgEe190RfRus9lxg/Htc/udVD2lxilEqcc
 ZN6tpdgAofHOxL8qUZsCCIZD4vPVPyMytxjnlg2/Ting08Pa/sMiV2lbvltXzlrRpqEQ
 u6ERzAOF8kp/Nsyn3uKFzCCCR0N4dMGCwLcxMQaG2kP0bOhX7QOT+Zn+JsShpaSNP3vx
 nZYeJTxZMhubJIAgdtZ1vueNnPNEuXNMwdMJuPUMtApC9XOCKkmxLVY7kJumW8UnqqJD
 j8gdZJcqq0RWpsMGfbccI98wQ4EDAEZu3r3nzltO6gDnUMBdW+ITCsbWXvcJwr0QIZWD
 OJAQ==
X-Gm-Message-State: AB4q+uH8NcHFe45i+V2NfffKBGRd6F7xBa4ZyOJFw8M8ubYkXcbeG4o+
 flQdceC5qP84hw2MBwmaITPhuAdJNkgVoR2Zb0EhyCGhT3zA1gdxhOrwxQpgArqW50Q=
X-Gm-Gg: AZFdTZdMEDARljCMflT30Lq+Yna/zeyx67nS6gvM8rJfayGkViEebzwgXfX5aNwjwEE
 hxHh2wkd0Z+Lpb6T/vFzcP1KWVpeCEdZn2F5Ax4HNW76yc8ieJI1y2Mlh8crGP/kY9vdJ103dWk
 0N4gtM3eDwfN4z6E1q8doGuICbu13VhEK9qurWC6P/gA5AZZukBE6yss1JNmiQRnSY1of9IpxJc
 JDzyE3PFVp2QG2Em4VK02ngNtlVUS31NZlFw5vhc3W9jm55DSzrlgPzpvBkR1g/8XvzjTzAMDI7
 eOBxnhHzMSnK7JID1kMrUsF+BHUxNqeL7YM8VSM6M5iszm3fXlrRUa4anehRMfq5hALSkmI53sz
 LBC3i0Gr39VavKPE00zT72cpewP5J0Nz7SKeVNWKRH1Xcx8m2uVOPzVWR6m+mrl4xX4uIjrKe7o
 9QeeqJYuu00O9js3txWFjyWShm6pQi3PlgJj1W1rK78gqzCzGm9Kum/Zai+W+Phiq3EfwZYjbHt
 f7NMbNiVEktyWOVd1OYof7FHPy9l9rA6aFTPuztpTtS2THyS3GwK6oIYnBnyJ/RvoQ181Y5npPS
 sJqoB+Dm8pTOwamBYjgQ9XpDuaMF+FPcgd4uN8tqlo7xSUX+YAhc8O4HusYezjpylNNtr/Y=
X-Received: by 2002:a05:6000:40c8:b0:4a9:760f:1824 with SMTP id
 ffacd0b85a97d-4e92496e138mr3450582f8f.21.1797338474665; 
 Tue, 15 Dec 2026 04:41:14 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f29591fsm3514988f8f.54.2026.12.15.04.41.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 04:41:13 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id B8E735F819;
 Tue, 15 Dec 2026 12:41:12 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Bjoern Walk <bwalk@linux.ibm.com>
Cc: qemu-devel@nongnu.org,  Steffen Eiden <seiden@linux.ibm.com>,  Andreas
 Grapentin <gra@linux.ibm.com>,  Paolo Bonzini <pbonzini@redhat.com>,
 kvm@vger.kernel.org (open list:Overall KVM CPUs)
Subject: Re: [RFC Patch 2/8] kvm: Add header dependency in system/kvm.h
 explicitly
In-Reply-To: <20261109171036.3806884-3-bwalk@linux.ibm.com> (Bjoern Walk's
 message of "Mon, 9 Nov 2026 18:10:28 +0100")
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
 <20261109171036.3806884-3-bwalk@linux.ibm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 15 Dec 2026 12:41:12 +0000
Message-ID: <875wwuiumv.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x433.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bjoern Walk <bwalk@linux.ibm.com> writes:

> The target-specific code in system/kvm.h requires definitions from
> hw/core/cpu.h (technichally exec/vaddr.h for `vaddr` and qemu/queue.h
> for QTAILQ_ENTRY).

"technically"

but this does raise an interesting question of why not include the vaddr
and queue deps in directly? Looking at hw/core/cpu.h I can see there are
some stale includes there and I worry about including cpu.h for side-effects
even if its unlikely the vaddr and QTAILQ requirements would get
dropped.

>
> Add the dependency explicitly to avoid headaches with unknown type names
> later on.
>
> Signed-off-by: Bjoern Walk <bwalk@linux.ibm.com>
> ---
>  include/system/kvm.h | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/include/system/kvm.h b/include/system/kvm.h
> index 26d55cc6..5d7c0f98 100644
> --- a/include/system/kvm.h
> +++ b/include/system/kvm.h
> @@ -222,6 +222,7 @@ void kvm_irqchip_change_notify(void);
>=20=20
>  #ifdef COMPILING_PER_TARGET
>  #include "cpu.h"
> +#include "hw/core/cpu.h"
>=20=20
>  /**
>   * kvm_update_guest_debug(): ensure KVM debug structures updated

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

