Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3507606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr+HmTKr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVYk-0006qV-Qb; Tue, 15 Dec 2026 11:39:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYa-0006no-5o
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:39:16 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYY-0007x5-QQ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:39:15 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38a456f1491so2211683eec.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 08:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797352753; x=1797957553; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=Vr+HmTKroAeuJA3aX2Wl1f7YKBC95+02Cchmh3uG7KvuhGP0tFC/8kvk5FAHhF4hVt
 O6YN1J5OYYEb4ObSOtnrmLCIqJ/TuR3ENt8tZNsOq3Yc1uIBlLQDgZhb8kWH8ob99Aoe
 VCv3KLQVshHtEr0c7gQ679uwcD1rmkvBYPlTIsP4Fy009UlzA3KnKU9eQ7l7vw/qXoD8
 DCDP4xj3a9pEprzg8yWvQp6wGsulAysZpnMjoWMJUhRNmueZxewvsBoJTF32qdR1vigj
 WvSDh/V6rd1eZXjCU8yXgyKC5AYWUanjQkuDguqemBOD2naOODghrnYTNS4/anmpuzad
 gcpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352753; x=1797957553;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=gljxVnFmTeYNQVmHlTVgyARJJK/Oyp+Xf479M0xFDMFiq/lVWMR00AGsBLJMClgsGd
 QlvMgnikUrXLMjtE+l8EQg2HTwld4r6OfiFJehCBkigeFCoPDWFG6Sl1X3L7x6QwVkRV
 yVIu4NORxCvdnBNIDLCjI//qhYW3lhnp1UmrBIYFRr/v0FpZI9bi9Ez0qTxv+Cgm816C
 CFi6ItMUwsmNS6lpeAGjKwjdP6MVgHdHK+9/BV4eXFyGYHFVhmdwTF5HJtzvhSqANn05
 7fv9p2zGKI+9vrqVqXG3JAW6EPIH8iKYD02zWo/sCdcpokTRTAqIZC8ePFmxJCuZ7fWx
 RBSw==
X-Gm-Message-State: AB4q+uHZHdgnYRkh3AKNkeM9tkvt8ipZpihIdHhwUvWbje0LWbqPEeAb
 FvlIaYRfdK7RXjdTvGf5wR6VFN52WLmQd9X+P/675w6gI/VS0FSUw0gnWozO6oTn
X-Gm-Gg: AZFdTZeA/gt6x7Ps/p6PFGT7t9EJ7qo7S76XrcuAk9gj6tOtto5gfHPmsYDuLwpZ+kn
 l2uP5qviBgD6B0zX3661Iy6vuD6moqbIoyv5Gt4nXNneBScPPkKn2QpgzCls4mNHrVYdnMDGoF9
 ujgaQjk3sc9XPVOIihH0tRdftShaBMaMNl7u+rLEo1DKltfKMkQE7wrM9nHsk7x7+MpjMkqcTre
 R/EuduLX+BKR8OvSNrRapvdvHzKK3ZXhTpbcBRwxT3y7RszMgVEwZAl4NdTWnGEyqbLJQc4khJI
 YvzHWnqazX/bqKB853FCGcXuuZVNzW3j7MalX9sgCLa7SOnl/QLx5nMM1HG1ZcOsXiGh4ReiUVO
 g0DxiNQBlJnH0Pq2tgvqh/ZztHbKNJylMik8rugWdBoEEX8a332IeiH5IMIpBBUnoXqo5j2VPWo
 MI+prwLSfFUsOXCQtaV0TcoCNW3M4JuBjcy5G9clYrVMnBmrnIQMgFWSaTuFIqYMzQ2vIKraP+T
 6JZVtPwYN2RK1vznMx2UDqnNv9PzZMfduikwJd/IHJMwJrkSr43udIgGxQjHDAzwSOnmXVPwwV3
 eyq0pbBDWjaFHAjUOFti+wO9hl5f6tFmUYqcoqXXvu+3IQ==
X-Received: by 2002:a05:7300:7481:b0:386:8d2:929b with SMTP id
 5a478bee46e88-38a40b08baemr3753594eec.23.1797352752948; 
 Tue, 15 Dec 2026 08:39:12 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm4772788c88.6.2026.12.15.08.39.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:39:12 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
Date: Wed, 16 Dec 2026 00:39:11 +0800
Message-ID: <179735275187.3405724.13949000095677554883@gmail.com>
In-Reply-To: <20261203174507.165714-1-boxzxd@gmail.com>
References: <20261203174507.165714-1-boxzxd@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Friendly ping for 12.0 when the freeze lifts -- happy to rebase if needed.

Thanks,
Xudong

