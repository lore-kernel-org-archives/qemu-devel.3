Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A3A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SmnzbNgX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFSj-0002Xt-Ih; Mon, 30 Nov 2026 23:27:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFSe-0002XX-RB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:27:24 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFSc-0007Qg-BA
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:27:23 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso12766390d50.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:27:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796099235; cv=none;
 d=google.com; s=arc-20260327;
 b=l5/ZIyO9FxKP/2IfVUXgxiaPmOpUbsp6cief/3c7ZVM0KqGEYwbtVdcgurQIwiEtP2
 5uIKJq3p0OYcUDzosZlFsATMpGbi7MAu/rpJQ99XoUjHnpmK1N52IuA9WC7kxYCfYnHZ
 IPBzdFuupYqgzwtCwyVfdCQw7m1/SkrLsM2nhlOkDVKoeWwiJ+6HCeh4U5He0p9S7a0O
 2h4BPw6id6a0jiuHy5eapO5YwWfa8vL6JJZtlWPEPGe9/M27ziuTkOF7oC3JYET39xdK
 /BPgUlf1D2qaoLaZlqVg8sA3gAD0Lp1o+3r7qP81lViBz9eokVVGDAiS1/sqJRRy+PQN
 cmvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=btKGHAwf37ZVz6Lk/zVSERZ+WUwQBTtbajPW+/I6JLs=;
 fh=85pFep1+OEAKKl362QBmp3fTZDyeMSwgrqEBKUd9duA=;
 b=fijR7pPbvIWujA/TS5LBFzAP5T4qW40cyvYPilLJxVs2cwlpLJKGkR7aGGahe9ECUh
 dQBwb6OHfiXXiR04EZxIkGopFJfR/WY+ESRku2UtZWufIUl1ZsMnSnB3+TIxJCT4sAEw
 SSiTWmPM0J67i86Qa7U1EdzQJkP8tWElN4vyXIoCBVpwnqEOAqGc/2zInG6KYrZuWw9+
 3XdC9foXH/jhYzl/Mzj7+obZzAtHlEyaeLEmQjWlsr6/P1ZbkfZ6AbsZ9TXWK5lNfAC9
 KLdsXrzmLw3i/7n9Crc381AogwrBVdM23KYqPlyUoogFShDTvaQdDgO54xkoQmTt0Tf/
 IYdg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796099235; x=1796704035; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=btKGHAwf37ZVz6Lk/zVSERZ+WUwQBTtbajPW+/I6JLs=;
 b=SmnzbNgXLLullnSynw0EHIjQJ++V9WB1lFiR35icYqnGGmG6ARkDSV2faW1ENY4Nnu
 2CEagLx0mibwal+9YvrQLhjomTmSp63SSodVCl4FTTWI/1j+PMe0XpGO/EBjpKCHp8ia
 Hom6Rwnbf+ZZXJ8QB7gFJz2KPh+9z5cymLb4OEXjkw8nonNLU7E9MZDXYt6T9BUEDsV/
 i/SF2WDas+41WMrdb/Cv6qoOFNLy1BSbA1PhMMXAdIFzr8RXOVM2j7XmZ+hLmmal36gZ
 MB0BgqhJ82HU0TOOC2WYSisnj8eppDCg48wOo/CD3RUkDzJ+jMJedLvWUAoXgrEPCiKN
 2XEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796099235; x=1796704035;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=btKGHAwf37ZVz6Lk/zVSERZ+WUwQBTtbajPW+/I6JLs=;
 b=ftG7PDAcHbX9fkFpm1R2nWeQLaR2C9V8uKVnOXzVSEKXzrPsLUXyx/IvUDyV+ISxd1
 cVlFWwAmJz8LEpLvF/aplwx2tBYLUmDyDVcr4a+lu5F1xAEM6HMqZHbH62zWIsmf27+4
 B14l37IKmKQq4BCUdFR/oXAejfNKvck2lNWmlOQ8x4BiYS6bvgn/O6yr0HB1nKGPvzb4
 vszaTQ+FtDWhbv3DCEZyCB37O93l5D5Nh8Fg4gq3aoVksXS7b++Db2VSgIOw5U5p/jkO
 d9jt1c1yEZ2xDdACgK397csLg1PgKW/AttBfVR6bBvCMbSjUXU51P+rw/cF4lgJxoIqD
 ZPjw==
X-Gm-Message-State: APuU4Z+BdtRi7Tf0WFDmjA/W6W0YCPT4sFHkIGQ3LA6Q0i4LtZGosSxz
 IE6LB8RcnLkzowDW8/91FX8jDTboA8vU3sBZBgDh0On6vbEGHxzawAWCNUqBvInEGb0nK0bCiGg
 tL/BKFfdxiax2VWWmwarZCYaINtH4xXc=
X-Gm-Gg: AZFdTZdOHx2logIvS6qo4z66Adp6r9JdBstthIoYmFqRbvR1NfZFS2YS4GAUboU1xBC
 ECoGAdEAg/wC1ikQEpAZiRK4+JZ8vUKnwv9HF+OIdkpmqRgNejz3or3CdwddC7FXytf4stDlsiL
 ED1NgY0dmV0ovrJfqcOD41EdoJb1dCnpwTx3oC1D8WjR5rwv1B4fxIDPTEWpm9BpZ/rGza+z+WI
 NhEu2WpidZRtVt88/63au5WqipMVPaeeCV212cDZQ6madLXDhelMNUvPq+FFwcmhj8inczk9R8k
 lzj9G9LsUTi1s/CLVNsTmW6W3VEF7JfywGioG6kYvf4ZdzYozB6Vos9iN4yd3zE0EhZ9x9jyRPL
 8/nnRPI/lujIL+oP7lJr+aKJdy/1z9/fCWTGjO1v8SVBaN4B2xmoRafFXmlz6LxwyFDo=
X-Received: by 2002:a05:690e:150f:b0:67d:b4d7:6344 with SMTP id
 956f58d0204a3-67df443315cmr11689133d50.20.1796099234846; Mon, 30 Nov 2026
 20:27:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
 <20261130-s390x-resettable-v1-2-84ae89a7bc53@gmail.com>
In-Reply-To: <20261130-s390x-resettable-v1-2-84ae89a7bc53@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 12:27:04 +0800
X-Gm-Features: Aa3M54oQUkPXDaKjFz-xXbKZEEEDxUQCe75NjRYwSPF3LUJnA9UWIZPK_CK9tlY
Message-ID: <CAEUhbmX=1jQDJhgLF7cnRGP_nwjbMds7xnSAXGQu4qLJ9tix9g@mail.gmail.com>
Subject: Re: [PATCH 2/4] hw/s390x/s390-pci-bus: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Jason Herne <jjherne@linux.ibm.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Ilya Leoshkevich <iii@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Cornelia Huck <cohuck@redhat.com>,
 qemu-s390x@nongnu.org, 
 Farhan Ali <alifm@linux.ibm.com>, Jared Rossi <jrossi@linux.ibm.com>, 
 Zhuoying Cai <zycai@linux.ibm.com>, Joshua Daley <jdaley@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:16=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_HOST_BRIDGE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/s390x/s390-pci-bus.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

