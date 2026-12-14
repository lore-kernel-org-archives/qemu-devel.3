Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0053606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PkXhe/uc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdA20-0007nM-1U; Mon, 14 Dec 2026 12:40:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdA1s-0007mJ-FJ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:40:05 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdA1q-0006zV-J0
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:40:04 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso11595295e9.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 09:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797270001; x=1797874801; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rKsX90TXsX9x6Q8BJn+5yCnzhYMRwIRgHGeAi9yM+eY=;
 b=PkXhe/ucQb8YTHqx0MB5eq+HbMgkfqoq0PUQDGkG3GFqoqOp1uyF88PACl9GJ4BGKN
 g5m1WgCXV40gD9OTgW5jNicJd6Jl0cMEmu3YXUYUMTeFXOM5muSzz3MWn9WdAwf3R1+W
 CTomYOs/81XgfGPbc9tGOnJfaBB+dbYBvBSEFReYUksGk7F6GR8taeqtI5LMM+oLw+Co
 Xyj3aVXP+AkLP+Oi2/s7YoFqFYUDIgpzoWrj//40NH/gPltkG1KZlFWG6mTA6EXJ3hIq
 QshR/2X4AnTevNzqk3LdATtZtJBIeLFGYLN7lkmL7AFA2JFK7bCc9EhDwvnRQMjPeuRm
 MiZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797270001; x=1797874801;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rKsX90TXsX9x6Q8BJn+5yCnzhYMRwIRgHGeAi9yM+eY=;
 b=g4z8S/GtkG7lxO4fUchk1MqzjEslbxSS9TmUW9XIyjKTCPKn/UR1JVP6SeyFsNMksl
 YpLZkvFBJVBffOyN9sZMrluxI3gmQdjPoPOMq7+1PL2hA+dyb1VkDd+DByRa+F+YD5Rs
 K5v0nXj8GJYoCuLhqhXnfEWSIp8RQqBstUheWii5J6VdOrDxsgaJKV1H/7hq2mwy5rls
 8CvBDYhPcDqwOkFBbmft50sa2AarQ1GbATDj9rgQsDx7psXMkgwG9OetzBdz2oJo8K2c
 rZFVVYtQ2Mqj+OQjkIkd4iALGjyCamUznmsAWsqaXMuWJIo39OeE7B8hOPmgP4uaocEZ
 0tRQ==
X-Gm-Message-State: APuU4Z9DUaAIVo5XYIBtdJphbYyE2qUngoaY2Cz3F5MT3ZtqFEDyPMRe
 fO/yF+xAHIQQckSXwq2J4KuTACh61aePt+ZjtaQ4XNUW8BxKzfoVS1hL/LAb62S/7jM=
X-Gm-Gg: AZFdTZd8LLQ3vmPkfRm/pbGj9zjc2hlKnZf3H1jPvor30X1kjU96XCFQe1rlav17mCl
 deKlfHn6LsDom9CM4P+rFpjKexw8X9L0TF0qtK216GrXQ0uFK6jNOxpGYkpFo+p7VgAmU38Y+qo
 fp0+DfYkhWyYxJ4+vZVKLWxBT9bELG5kdLggwHuGvnmfKP3ud6Iqa3yeMjdsgvH7j6aWFAfnQRh
 Z+6M/FqJpAS7lsgQnzPUs5Vg6W7lnP42miwvBeAdcE37uV8HPuSAaSQCnb4/ekfnJk6VbM9QR+n
 pwkcVHk2MtAFc4UwEzq9ijMfTnL8zqxcuDWCgTr/Yh3QTS4CQKGhlznlSXRiIdV9vNFqlQn5pCK
 D5wdXMSK+jkFur/Jt6Wq1L85cPUvncCzv6zL6HnjO13qe7WFgjQ8sMpprUVnQ80k+xIp4iRSsX2
 1DNQ7kt/aEUb23Tm/zTJpcputQscWDC0lsM0VHepyY7d0a0T0Vy5F4KzT0VfDSJzX8tyOKUDuw4
 civf7eGAF8ALoIl1umGoqnQoogfjv5AcRWOj0/C6tCePwvpTn2+cufvGaGHVSSOVXQExpTCaHMB
 cr9JCqmY219uR/ntt1hJaAkjmMprtyLJVvdsjWo7xG5POvxqgg==
X-Received: by 2002:a05:600c:34c8:b0:4a2:392:9de2 with SMTP id
 5b1f17b1804b1-4bc34d91abdmr136883015e9.28.1797270000709; 
 Mon, 14 Dec 2026 09:40:00 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e873ca1ed7sm2410135f8f.19.2026.12.14.09.39.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:40:00 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id D46345F92E;
 Mon, 14 Dec 2026 17:39:58 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Bjoern Walk <bwalk@linux.ibm.com>
Cc: qemu-devel@nongnu.org,  Steffen Eiden <seiden@linux.ibm.com>,  Andreas
 Grapentin <gra@linux.ibm.com>, Mohamed Mediouni
 <mohamed.mediouni@linaro.org>
Subject: Re: [RFC Patch 1/8] hw/hyperv: Move hyperv.c to specific_ss
In-Reply-To: <20261109171036.3806884-2-bwalk@linux.ibm.com> (Bjoern Walk's
 message of "Mon, 9 Nov 2026 18:10:27 +0100")
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
 <20261109171036.3806884-2-bwalk@linux.ibm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 14 Dec 2026 17:39:58 +0000
Message-ID: <87pkv3iwwh.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x334.google.com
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

> hyperv_set_event_flag_handler() uses a symbol
> (KVM_HYPERV_EVENTFD_DEASSIGN) from the architecture-specific KVM UAPI
> header file and therefore is target-dependent code.
>
> Move this file to the target-dependent sourceset specific_ss.
>
> Signed-off-by: Bjoern Walk <bwalk@linux.ibm.com>
> ---
>  hw/hyperv/meson.build | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/hw/hyperv/meson.build b/hw/hyperv/meson.build
> index d1cf781f..ef5a596c 100644
> --- a/hw/hyperv/meson.build
> +++ b/hw/hyperv/meson.build
> @@ -1,4 +1,4 @@
> -system_ss.add(when: 'CONFIG_HYPERV', if_true: files('hyperv.c'))
> +specific_ss.add(when: 'CONFIG_HYPERV', if_true: files('hyperv.c'))
>  system_ss.add(when: 'CONFIG_HYPERV_TESTDEV', if_true: files('hyperv_test=
dev.c'))
>  system_ss.add(when: 'CONFIG_VMBUS', if_true: files('vmbus.c'))
>  system_ss.add(when: 'CONFIG_SYNDBG', if_true: files('syndbg.c'))

It's a little unclear if this should ever be shared with the Arm
version as this is only driven from Kconfig symbols. Mohamed?

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

