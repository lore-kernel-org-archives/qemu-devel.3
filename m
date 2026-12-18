Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0382606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G2S/IgjT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xee23-00086o-HG; Fri, 18 Dec 2026 14:54:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xee21-00085R-N4
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:54:21 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xee1y-00007l-6r
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:54:21 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so773031f8f.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797623656; x=1798228456; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YHSH1nNaGI/GVky8ByG/zOe1jNaQrMtCNbqpjofOn30=;
 b=G2S/IgjTyvAtPG8rYRp2eRxVSBuY8RtMCKOC1JFefe2iihuMn7zm0lxtt2++ogclzp
 aTZNcGCSntak8M/XqZj+OGn8eKvcBbQbVO1wldJlk7QgcYDVIbFxtjEKxJkQ67QWeDh6
 Vy5X9SEHsxTrUQTQ47fomD8dXT+N9ECUITGf0CheXTfA3TReYdAgFA7g+Ed2tjiSNeMq
 hBGAE8ZuTGzqotmucdbih8cElh7DPKIDeL/wj4eSwVSBgVVOXpt6zwOKg0uKir3y958K
 ctKbhvRrx+s34AZTnVx2qsRhfm2R3pYl6ZyopCFlojNZTK9SSIkOiedY3U7S5tx7ztAI
 yoNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797623656; x=1798228456;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YHSH1nNaGI/GVky8ByG/zOe1jNaQrMtCNbqpjofOn30=;
 b=R20vDhhmSCcCOga5nGN8xAzMI2/p6EUWHodM1FA9Z96W5ELZd17cRgxB14YP4Axcvo
 v7jtKB8b0pjXtV67dcDtgXGi039TiKlucbmpt3nSxobk8vJRtojXseuqjE/yqaNa2Lxf
 kubGcWO6b/oBvhTBrCE+LP1szQPX0kRPqrwFKNzNyFRnRp1zN34luOOsa9jTj1pAVEc8
 7nrqTE83XJefa8EmvXR/H1GC1wLIGH2BSUvy8ENhVVOgtLQCQgYK7eR/IEAD5Y82gFZD
 Scg3p8zAJAfUXF9EqsoPXzF/PAy/sDXAgyL7zTnlTCPJTX+mtuV8eO9Wkqzn13AViI7D
 R+5g==
X-Gm-Message-State: AB4q+uE9+hRN9QYU/vUsJJx3yguRA8Et4vGkTnBO0rcEMWxwvcmIKoMZ
 s1RhciZ7Kmp4XN7sLFP0/Ls2MY8PEPPOzy0Kd7LsF6TvAwhonPAtRlemU/blDu+sRVw=
X-Gm-Gg: AZFdTZfpw/8L7FX3EGFY8XzpGBAEJbiNP26tXY3S2lB9zw8Enyo4+TXv5QTNU4hec8y
 GnBPVT3djx44sPYXh1iH2UJQr7I3YDKFisvgqf/LRu7ZA+4um1gwhGDlwYfV6OdgSAC645JXmbj
 ujMOwdWppIDxXZbLtY+EBRYA5+2ztsjPfKLKQXb9jbUdUR9FwPOul3oIvxmA1hMbxpi2XiG11Uo
 oiBAoJPRT4GAfy1HgytIX5Pb6Uswq4TseVesE0pB3VtOVwE7I//jpiyKKr3OIholmdFXhYhtw24
 lHFGWung4sqedxzoY0SQGWhx4VUlCF1gnKu9hqmmHGW4yUVj6VXqmkpu1xH+yjfXuAFkl2W5OsZ
 zWkU0ONLpSiKh/L78H8PDarmoJt+riU3U8B/fvHdZNuW/em8/yWIbEmox8gjb0IT3wDPvZBmdqz
 Ueh5fTqwC8uqVOC220fc08B8O6sezApJUokdZEoR8lB6i9sYf0D7hc3sFg1gJozMa0GFpqIvJxk
 DvSLSHCoRYqwXsLlDoujYA0MPd1EJ7wKioO+p9zNZB9hjCYFa7nvWKM0ciwydDjIsI2rRT/T6m3
 QR2v89EOk7gpf+DknZ+rZFrP6QD7fh9JGvzKhZSQQwJJC/8xgg==
X-Received: by 2002:a05:600c:3f14:b0:4bc:2f60:29e4 with SMTP id
 5b1f17b1804b1-4bd9e0ec4a3mr118263805e9.34.1797623656083; 
 Fri, 18 Dec 2026 11:54:16 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm17618335e9.6.2026.12.18.11.54.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:54:15 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 51F855F7F1;
 Fri, 18 Dec 2026 19:54:14 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: qemu-devel@nongnu.org,  Richard Henderson
 <richard.henderson@linaro.org>,  Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,  Philippe =?utf-8?Q?Mathieu-Da?=
 =?utf-8?Q?ud=C3=A9?=
 <philmd@oss.qualcomm.com>,  David Hildenbrand <david@kernel.org>,  Eric
 Farman <farman@linux.ibm.com>,  LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Bibo Mao <maobibo@loongson.cn>,  Palmer Dabbelt <palmer@dabbelt.com>,
 Cornelia Huck <cohuck@redhat.com>,  Weiwei Li <liwei1518@gmail.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,  Chao Liu
 <chao.liu@processmission.com>,  qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org,  Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>,  qemu-arm@nongnu.org,  Daniel
 Henrique Barboza <daniel.barboza@oss.qualcomm.com>,  Xudong Zhang
 <boxzxd@gmail.com>,  Ole =?utf-8?Q?Andr=C3=A9?= Vadla =?utf-8?Q?Ravn?=
 =?utf-8?Q?=C3=A5s?= <oleavr@frida.re>,  Song Gao
 <17746591750@163.com>,  Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
In-Reply-To: <20261218025650.52198-1-kmehltretter@gmail.com> (Karl
 Mehltretter's message of "Fri, 18 Dec 2026 03:56:50 +0100")
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-6-alex.bennee@linaro.org>
 <20261218025650.52198-1-kmehltretter@gmail.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Fri, 18 Dec 2026 19:54:14 +0000
Message-ID: <87cxqy9xg9.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Karl Mehltretter <kmehltretter@gmail.com> writes:

> On Thu, 17 Dec 2026 at 23:21, Alex Benn=C3=A9e <alex.bennee@linaro.org> w=
rote:
>> + * Mark the scope of a helper which stores to guest memory, whether via
>> + * cpu_st*, atomics, or through a host address from a probe for
>> + * MMU_DATA_STORE. Any code pages invalidated by those stores stay
>> + * locked against new translations until the guard goes out of scope,
>> + * so a stale TB can't be generated before the stores have landed.
>
> The guard in this patch can deadlock QEMU because the page lock and
> the BQL can be taken in opposite orders:
>
> - On a vCPU: a store crosses from a RAM page with TBs into MMIO. The
>   guard keeps the page lock from the RAM part, then do_st_mmio_leN()
>   takes the BQL for the MMIO part.
> - On a device: its I/O handler holds the BQL and does DMA into the
>   same RAM page. tb_invalidate_phys_range() then waits for the page
>   lock.

When it gets hard to handle these weird cases we can always use step
atomic:

--8<---------------cut here---------------start------------->8---
accel/tcg: fallback to cpu_loop_exit_atomic for split MMIO/RAM

Handling weird overlapping accesses to RAM and MMIO make avoiding a
deadlock a lot harder. Hopefully this isn't something that happens a
lot in real life but when the guest does something this deranged lets
apply the serial execution hammer to make sure we don't screw up.

Signed-off-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>

1 file changed, 14 insertions(+)
accel/tcg/cputlb.c | 14 ++++++++++++++

modified   accel/tcg/cputlb.c
@@ -1773,6 +1773,20 @@ static bool mmu_lookup(CPUState *cpu, vaddr addr, Me=
mOpIdx oi,
         }
=20
         flags =3D l->page[0].flags | l->page[1].flags;
+
+        /*
+         * A store that crosses between RAM and MMIO would hold the
+         * code page lock from notdirty_write() under STORE_GUARD while
+         * taking the BQL for the MMIO half. Device DMA takes those
+         * locks in the opposite order, so punt to the exclusive path.
+         */
+        if (unlikely(type =3D=3D MMU_DATA_STORE &&
+                     ((l->page[0].flags ^ l->page[1].flags) & TLB_MMIO) &&
+                     (flags & TLB_NOTDIRTY) &&
+                     !cpu_in_serial_context(cpu))) {
+            cpu_loop_exit_atomic(cpu, ra);
+        }
+
         if (unlikely(flags & (TLB_WATCHPOINT | TLB_NOTDIRTY))) {
             mmu_watch_or_dirty(cpu, &l->page[0], type, ra);
             mmu_watch_or_dirty(cpu, &l->page[1], type, ra);
--8<---------------cut here---------------end--------------->8---
=20


>
> It needs both at once: one store from a RAM page that has TBs into
> MMIO, and concurrent DMA into that page.
>
> I tested this with an x86_64 system test on the pc machine (-smp 4):
> - CPU 3 keeps running code at 0x9f000.
> - CPU 1 stores 8 bytes at 0x9fffc: 4 into RAM, 4 into the VGA window
>   at 0xa0000.
> - CPU 2 loops fw_cfg DMA reads into 0x9f800.
>
> Results:
> - base: 20 of 20 runs pass, about 5 s each;
> - patches 1-5 only: 5 of 5 hang;
> - whole series: 20 of 20 hang.
>
> Stacks of a hung run, trimmed (655356 =3D 0x9fffc, 655360 =3D 0xa0000):
>
>   Thread 4 "CPU 1/TCG":
>   #2  qemu_mutex_lock_impl (mutex=3D<bql>)
>   #4  do_st_mmio_leN (addr=3D655360, size=3D4) at cputlb.c:2497
>   #6  do_st8_mmu (addr=3D655356)
>   Thread 3 "CPU 2/TCG":
>   #0  qemu_spin_lock
>   #1  page_lock
>   #3  page_trylock_add (addr=3D651264)
>   #5  tb_invalidate_phys_range (start=3D653312, last=3D653315)
>   #15 fw_cfg_dma_transfer
>   Thread 1 "qemu-system-x86":
>   #2  qemu_mutex_lock_impl (mutex=3D<bql>)
>   #3  os_host_main_loop_wait
>
> When it hits, QEMU hangs with one host CPU spinning. SIGTERM doesn't
> end it because the main loop is waiting for the BQL; only SIGKILL
> does.
>
> This was found during an LLM-assisted review with a TLA+ model of the
> locking, which predicted the deadlock before the test showed it. The
> model and reproducer are here:
>
> https://github.com/kmehltretter82/qemu-formal/tree/4669-store-guard-h1/46=
69-store-guard
>
> Thanks,
> Karl

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

