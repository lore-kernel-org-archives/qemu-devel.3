Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF80A606A334
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ksJ614jC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYmNh-0007g1-4d; Wed, 02 Dec 2026 10:36:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYmNL-0007dn-V9
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:36:08 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYmNG-0007wE-5k
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:36:05 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so9566788f8f.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 07:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796225760; x=1796830560; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=828fLO41ByYi+Lc547c/1vN0DxWGYiqC09oKqcY96dI=;
 b=ksJ614jCitNiHoqSQydT11tJ8s4EBZ1FqUEnKEv8/bEk/x23NXnk15V68aFZIyfHzt
 aGE4LrjRmfnsVXi049RWRwBpiP7GF2G9uhvpfU2Ygc8UvvVZXaX9vY3RD422vlovVJVG
 ZM7R4iiWLQb3j8kc05L6HsU5JiaPEma5JLmjS9g90/kpVZXsJuK8bdFpxQ3ltR9Epiy9
 2VcZC+QouUKJBayEmtJJvk47aT5YhVX8mZ8Bzn37I7JNCxzAcU5OkUqBPWAdM6/XR4mA
 9JOgpZ7rC5pns3DCIIsnAZSr6RzAuWeqpVHRcxdl1FFEvwuk3nt9MfAj8WD978bB11HY
 0g+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796225760; x=1796830560;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=828fLO41ByYi+Lc547c/1vN0DxWGYiqC09oKqcY96dI=;
 b=B9O1y143/DZZJfMU6QhR5VsoKezbTELtcOmo2WAlhGNGJbqk/zKJfbU6bRU6EyaZLm
 V/TGsPgJDyBSxoEK9sps+6DGGU376yzFOoIDdIE+WeSH6Ar7z0uLaZHQy3F2zkAx1lyc
 QkWRNnNw44PgFlvcbmQYbTeusvEgcHBmI8K7dsNa5Dd785PHCQHEDKR2k1bEJS4g2gce
 pDoJ8pyMUCBD6TBjDYidiSmdiALlcL4O0nAhExk82Of25azwKVoY9xH05itTgbLg6TQ9
 VpwP4IbJxN3jcizpc4fSSI5fyGHp9SmBqtzcpP2k4tKfupXJQVDmJIFONrNafahM3Cu2
 GRgw==
X-Gm-Message-State: APuU4Z+PiD4FHqnsYEdN4VyZhpI9iXABQ4uJue9z4qz1I4DdLJp8SCJD
 1TRYDFrpCSUT1/lbUHQy0nZ8+srBZc9i4plGB1OXCGnl4E5+gsqi4K+Ov3oE+UTsB8g=
X-Gm-Gg: AZFdTZcuye6s5mCuynYcyHmx94QDIxq2kCpzRrKMgfRVTLY/F2lbui92Zkdtn9BbyQ4
 G5jk7RsMmxAPSJ/fhGMQh4CjhDOWMt9MPHDpzSk17E++gAfkV40sijsBbtY3J04lgWWFYX9xxHR
 UXh+l02EjWi91xifEgYpSNn4XNqDimOTf2lDyy7eV9nWY21TKV9ZjMQbyt+Jlhnlwj3kouWbFG9
 HVCN/MS2j6E6Lx55iQ1ImBHIJSTlBmZy5hqFWvnGSF3gqj9lIi5ROPMmtYkOKODgUMZvQ+/qTi+
 bstK36HsjPeVBGqiHS6blzfrGLS5lg5snR9Hlm8zTdHuSrYIjERAghkm75rfHXS/Zzs54JtqETt
 adfjPfaIwXlEXIf8HcrIn2bNzp1XM7ci01fzC8wJnEXPmR5rPbf8vVKrpJSFKCO57LQYa7L2KTA
 beREcdRNLqN/9jbpnw9tetWN7UCDbYDCo2H1LqNlahivdVzEGdZeoY0fOHrowPr1ByqjMQJ9Bin
 Wh5FNl4TjTvYGaOFKDxx/9aqfGG9QzhLCk52ap3fJXVnkGPCc434LQe4M59VBqBbzGuBCirHg6q
 QB2csayHt9DAaK7xSFnSPznCxtvz
X-Received: by 2002:a05:6000:29c3:b0:4ce:a6cc:18d2 with SMTP id
 ffacd0b85a97d-4cea6cc1bcdmr1265f8f.10.1796225760030; 
 Wed, 02 Dec 2026 07:36:00 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b2052c8sm78802024f8f.41.2026.12.02.07.35.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:35:59 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 1A5535F9CE;
 Wed, 02 Dec 2026 15:35:58 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Arkadiusz Grzelka <arkadiusz.grzelka@arivemb.com>
Cc: qemu-devel@nongnu.org,  pbonzini@redhat.com
Subject: Re: [PATCH] replay: split long instruction gaps into several
 EVENT_INSTRUCTION
In-Reply-To: <20261202132030.7-1-arkadiusz.grzelka@arivemb.com> (Arkadiusz
 Grzelka's message of "Wed, 2 Dec 2026 13:20:30 +0000")
References: <20261202132030.7-1-arkadiusz.grzelka@arivemb.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Wed, 02 Dec 2026 15:35:58 +0000
Message-ID: <87zeun1yqp.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x431.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arkadiusz Grzelka <arkadiusz.grzelka@arivemb.com> writes:

> In record mode the instruction count is written only when a replay
> event happens. A guest that spins with no timer, interrupt or I/O
> (and with -icount sleep=3Doff, so no warp checkpoint is taken) produces
> no event, and the gap since the last one grows without bound.

What sort of guest has no timers, IRQ or I/O?

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

