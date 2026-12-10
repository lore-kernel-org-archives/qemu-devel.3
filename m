Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4834606A33B
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WEM8InZj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdLf-0005lO-2h; Thu, 10 Dec 2026 07:34:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbdL7-0005j4-UK
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:33:43 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbdL1-0003Rc-Av
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:33:33 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so16184755e9.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906008; x=1797510808; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tRDJ47RxwwIktxxL3xkpoFmYQ+U0p7Jj3lBsn8S5Rho=;
 b=WEM8InZjNBe57M52IM1WiIS/JVGxUOfkJlfRSrBMwXhFghBgR4lMWBuniuwkhpG23V
 JVra6uJ4g+mYqM44uLXq3Q5LCNzkxji5p+s79LNUcvBueKcF6TuxIIiSr/EN6Jd/lppz
 HtfJ90zITOzoWCRiQ0iv9dixy9us6zNxV+srOpjelL8mZHo0NVOYQkimeWvT6ZnAnVmo
 xdZ7V4QuF7mtInzKhPb8JaFkukoUo/Ju7hD2yw+QfVtBQQWcJ69IQEotfPvsQ+HWdQ6/
 9/j3SXPKnHYUOPliP1k27uKtZTzjY8BfRbZpbD3z5BjiSHv4L1doqS+8FVkzX4Kna4fJ
 6HxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906008; x=1797510808;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tRDJ47RxwwIktxxL3xkpoFmYQ+U0p7Jj3lBsn8S5Rho=;
 b=1ZBmEnOh055HKQJADU4pXEyjKE2LP1PD3hIwTUVct1PY54GABkB1SJcM6+ju3Y+K/J
 1eN96FGNLKVs5Vdkatxg0vn7UPp6ObAh9sxifAXGKcbM9xtEjsD8Yu1xS7GDrMWO1FHh
 OEk6TDQX94eZxO60TipjP/c+WmJOzS5a4UnEpFl4fGd6iXb6eUkq2UPH4v0yh+uAcOSZ
 wDb1v2pGvBmDVKIgy74T/N0/WpYKjo++OJV9Hd35V3gQKmoXpZpjZ/SyEQ9SEw/ZEQQo
 cAE0OGTysJSFEB2efMU6nf0Y0F+fktkm4A2S16CfTyHYz1cO2C5BlG9p9su1VgpttIvv
 Cp1Q==
X-Gm-Message-State: APuU4Z8SnR2975c6UhPvzgSvqgzNLUl9AgiQ/2RPlkqjj9vzVfdeZYsG
 svl+Pyk5LkIiCkDFpB0NPwLWptERt8ON4Sz5BeT937HySEncKzbHbdOP1QYG8MIyvm0=
X-Gm-Gg: AZFdTZebsR1SDg0vk7CYmvcf3fLjRtRnp77EXfHWPL8NMZRL3XmLsj4tLRnjK51anVK
 ZI9tGczK0DIokIYTX9FBX1EojXs8IwdDf7C9QtyGMBBMDgo6+GzVB1SfiWtXbyyWd6V2I8bc37W
 EfrOJNP+b+VHdEYMR3XvrldBbJRbLsJXmERPieIdQQNP2ryhjZxqgsCoLppV/InxXfXrZ+Vsg+0
 YQNcqNSPOfP7jOIwKl+0eExbYR/Lko+DbJrg1qupLNNMZprigWk491A2/x23FGnO/dKNDl3DG1e
 RqhWWs6QyweM2r85f1B/0EopKM+0iVaom8jNaguNN9bLHKH/eaQn8qqbeAudIb4AH2evnjIoMCh
 gWneqZn1Ptz914zBU70Y+8mI5qjGXHl+y59zLn3Ez7OV7TwcgZx7Z9nsXwWdJRihjM6p/+sHlnO
 mPOXEjaDksLjFdxRPNglW/sA6e4g/NwhkJv6yvaA16p1WL3v9UFNcOeCacdXEf/94QqcbxckY+/
 whQyCNkf5orjuy0R66o7YuMrHghnPbJVeG3xrMIc3rk9RP2uMSCkqCmiw7Mc27dieG3XDT00zi4
 iL5IdZBeYTuCcEOdep0kClrEYjfq23HLwcvID4HhXdf2B/wPguE=
X-Received: by 2002:a05:600d:a:b0:4bb:65ed:b55c with SMTP id
 5b1f17b1804b1-4bc0ed5d78amr91873685e9.33.1796906008343; 
 Thu, 10 Dec 2026 04:33:28 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ab0a96bsm46987955e9.5.2026.12.10.04.33.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 04:33:27 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 608E55F87A;
 Thu, 10 Dec 2026 12:33:26 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: admin <admin@petrosky.io>
Cc: qemu-devel@nongnu.org, Stefan Hajnoczi <stefanha@redhat.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, Thomas Huth
 <th.huth+qemu@posteo.eu>, Daniel P. =?utf-8?Q?Berrang=C3=A9?=
 <berrange@redhat.com>, Helge Deller <deller@gmx.de>
Subject: Re: Offer of x86-64 compute for QEMU infrastructure (PetroSky)
In-Reply-To: <I0PP1XB11VU4.UKPTMOT4R0K13@mailcore-7985cfc6f6-87nzr>
 (admin@petrosky.io's message of "Tue, 08 Dec 2026 00:07:44 +0000")
References: <I0PP1XB11VU4.UKPTMOT4R0K13@mailcore-7985cfc6f6-87nzr>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Thu, 10 Dec 2026 12:33:26 +0000
Message-ID: <87v751mi21.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

admin <admin@petrosky.io> writes:

> Hello,

(Added a bunch of the testing people to the Cc)

> Your sponsors page says to write here. We are PetroSky, a VPS hosting pro=
vider running KVM on AMD EPYC servers, with data centres
> in Paris and Montreal. We rely on QEMU/KVM every day and would like to
> give something back.

It's always nice to hear from people using QEMU in production ;-)

> We can provide x86-64 virtual machines with root access, at no cost, for =
CI runners or other project infrastructure. Before proposing
> sizes, we would like to ask what would actually help:
>
> Is there a need for more x86-64 capacity, or for something else (build ho=
sts, test machines)?
> If so, what sizes (cores, RAM, disk) and how many?
> Who should we coordinate with?

We broadly have two types of CI runner in our project infrastructure.

The first is a kubernetes cluster of x86 runners that run the GitLab
container images. Currently the cluster is hosted on AWS although having
a second provider would be useful to have some diversity and avoid
cliff-edges when it comes to renewal of the donated credits.

The second is a series of dedicated machines of various architectures
that are custom runners (see .gitlab-ci.d/custom-runners.yml). These are
commissioned with ansible and usually make the hypervisor available so
KVM can be exercised. They also rely on someone volunteering to ensure
that updates are applied and occasionally un-wedge the runners if they
get stuck.

Given you supply AMD machines they could be useful because there are
differences between the Intel and AMD KVM implementations as well as
features like SEV which are currently not really exercised in the CI
coverage.

Looking at your hosting you offer VPS setups. Do these expose nested KVM
to guests or would you offer bare metal machines with access to KVM?

I also note you offer accelerated GPU services. This is probably another
under tested area in QEMU so having some runners with GPU's to exercise
virgl, vulkan and rutabaga would also close a gap in our CI.

I don't suppose you offer any other architectures or are you purely an
x86 hosting service? We have gaps for non-Linux hosts (BSDs, Windows,
MacOS) as well as the less common architectures. For example the ppc64
runner is a VM so can exercise virtualisation at all.

Finally one problem we have faced with community hardware donations is
the human sysadmin overhead. It would be really useful if you could
provide a volunteer to work with us on getting the ansible scripts
updated and tested and then keeping up with general system maintenance.


>
> Thank you for QEMU.
>
> PetroSky
> https://petrosky.io

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

