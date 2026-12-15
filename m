Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340C1606A324
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IipPgQzk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVYZ-0006nI-2P; Tue, 15 Dec 2026 11:39:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYV-0006my-DZ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:39:11 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYU-0007Bu-30
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:39:11 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so1123015c88.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 08:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797352748; x=1797957548; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=IipPgQzk61xG1j6K2nzeGjE5j1AXz+b2ub8tBEaR4xDzZ+unrfPcvqZCT88DihGgpN
 KconfCtCdCwp7dyfcEIui4UOs88Yk1+CxcmHfAzwoOrAwFqZUD5H2qdFuALyYxUwg8kQ
 Xwrt49wmKycztnu1L6fUqUUQLw6xs1q0u+RTULsayZAEbBCEcqFLRCR+O6beGF+4+FVW
 NgGjhtQyqInPJI6JyPlKftltyvprEfvmvq1TQ0Eit9f2ddrjv93QLTA+f0RmPnZmb3Av
 iatwh1a5Q1eVzA+fiWBQoVUN+vX5rHt63jYbQcHqmXGKwAesb1RvmaJRg6FmfJPe7fTK
 C98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352748; x=1797957548;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=OW1mogcZtAODpoHQlFnfv5QO5d/24w7MDFd/bqG8IY2qY6j/fIG4InxN0/y7oJmVRR
 LdfD0o+Kb+bkuQm2EppD9a4X+FJs8DtU6tOu4BLfYAD6i5HHaMz+ToiCkPJTZOAwdvGI
 fL5YSRg4cb5Rnm028xvJ76xRphCjo+cMVgFK1hkd4E/RFriaKuWnhu6IRWHz1qecjxjG
 HbD4nIGA+MB9x0QwTK7qM4AM89nFvQgYMpWc8bYilqJIqs6H9B6GCO5VPUHsWNFJCdkI
 wflTEmrYs9vQuocO/2MAmNOiG5A/fnE5yXUqP5g/yy0oC950sDbtBco9QVHz4WyA9O+Q
 +0YQ==
X-Gm-Message-State: AB4q+uGiEbF7ay0wl8zC5xNdNlFKcOjnVJe2FJGacghtaIcn68p0pIkk
 zchVtWX518uyPXQ82wN/1i16hNj3DsRltVBVMQqm3PG2EbTcdgg+3vE/sQ9TfLtL
X-Gm-Gg: AZFdTZexAZJ7B6VVdzvWaLZtEzGpnC+NiZ1rcy1yups2w5kdO8rASb0YPqzoLpzz327
 3bAuTg1zCuE9YoKBQbQGIIs7cO2yKsi+o90gesHuR0nGH6HGl7bluj5DhHc4r1MiTeZOGjvCHVj
 QqNLVkQfM4ntIdCN5XNhLQ5Uxq2R2gfAUTNc+GBplK5KYIYvVGhyUJDomQ8Xo+GJX/Cd38KxXzQ
 CrPHTeBARKLFUMMb0HrWLubIISZojg8/aDxZZKSWs9OqzQRqLmjXGrt6PL7k+N3tbRpPLfT9/Ac
 uMQB88+k1f1C1zzNcjyVMycv28sLiqzo02goSDr/3M9/V+agQ9ffE6oDAUVmil9fR1v8ysH2xpP
 seXzsi2ezBs07dLMYjntbVk1+kYTXJYONc2tGZ5qeAT8Wy0b7dm8QyX5rBWtjqCXZhv9VrDZcwh
 fFbl8FYTKvbkwU0qzu+Yg6EFUeiwEk8yTZs1+qZiD99jLCQRyrDb8LBalXUNzIEj7VIweXc8c4N
 /X4hT4n7yDxoTGn/Ef60PVsdKQF6Y18zOgXe2heajwCMblCcxTTUwipit28EPZf7a5ykIFu6saI
 5l8rcxBrkp81lLb1sEj4dxvq
X-Received: by 2002:a05:701b:4514:20b0:1b5:227:7d1f with SMTP id
 a92af1059eb24-1b85744d239mr57686c88.11.1797352747883; 
 Tue, 15 Dec 2026 08:39:07 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm4772788c88.6.2026.12.15.08.39.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:39:07 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH] hw/intc/arm_gic: scope GICD_ICPENDR0 PPI clearing to
 accessing CPU
Date: Wed, 16 Dec 2026 00:39:06 +0800
Message-ID: <179735274680.3405724.13583109702090750613@gmail.com>
In-Reply-To: <20261203111020.3402018-1-boxzxd@gmail.com>
References: <20261203111020.3402018-1-boxzxd@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1231;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1231.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Friendly ping for 12.0 when the freeze lifts -- happy to rebase if needed.

Thanks,
Xudong

