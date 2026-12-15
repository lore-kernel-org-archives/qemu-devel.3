Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D3F606A322
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcW2k9iv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSbG-0002hh-6L; Tue, 15 Dec 2026 08:29:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xdSbE-0002hK-Hv
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:29:48 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xdSbC-0003mR-NG
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:29:48 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8ef7387257fso14706b3a.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797341385; x=1797946185; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=K4BNVRrPAsWh8lYQ0ZZ0uIQ1LiSjVuAjGUN5ePBx8Qc=;
 b=TcW2k9iveCJVpJ1eUJwNcurws+jlgKdEk8LEGDt4TrIMU9UGM3B27mkF+457gPKkNp
 CupEkrtrd2283iA60nhW+NMZbNQxqmiEOa1TSrHgL0Irc3gwvlgBL2YVdHewDcI0n7YA
 o6cZhGTNE9ynU/JBEwaQ7mtawinXs7WzB0Phl75mRLMwrD/UwGjRli+LUDT1eBqkhYb6
 zNsG09NGpTooYEZKg8V+bEEbq/oEDPd5UIJohcUvXmQJkWXT/sdQ984dy+x0VFSjMC1y
 j0F9tVaHLoVnjW6VTr1SBWmrh1aRSrmZloclOzblkiV+BpWDttKWvmV2+ieXgKbi1OJ/
 dcrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341385; x=1797946185;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K4BNVRrPAsWh8lYQ0ZZ0uIQ1LiSjVuAjGUN5ePBx8Qc=;
 b=uiLIkMwXV+DQLs0RhtzVi2OAiH19mYsxFY2tTcMqFyPYuNt1Gpezho7z969ZUs7Ohj
 nDulaQD1UD0e/qGUplglpc4zPlanJ3QwX+FNArQfRx64oHsiUR65kG5o1By8rqk42J6X
 X696JLmmKUF0SHdLN971CX6YSvi3VFVeFTrmXdnJkXLF8iB2aXixTs+fn4w3/MotwFS9
 lfaiZpvdcmkQzcWEWhov5hHreMVWyQFsTwiggJGqaclPErXgxnsCiNkI7iVVOJSdcuxv
 ao7nT8EtBcm5H5ufbdUf9mAPLknijBbAdh4gda9qGxtzNXaATabnZrg8OqqiBeENpSpL
 uVCQ==
X-Gm-Message-State: AB4q+uEs2RTk2yqESCaFzVEpbklfiuDpkKHXV0dnhbNPWS2kq2eFLbzt
 knFKANWhiRo9YPTY9aKd3ZvSGG3gFxVmKsW+y3WvxRNX17GDggkzx16a
X-Gm-Gg: AZFdTZckD+oNpE3uMKj9nuOqyiaQqftFMqXWHYm+JLN3BgS8gAfzo6V1Etca7xycoBE
 VvrDVpOvhJIlg3ky7SLQzLnLLAMAe3VnsRQgM+z4oRkFFFAGLQ5xCU1lzvH/odJ7nF+LXT0Ayqx
 KkL3ip0u2+DFqHUdnCXeUKzdpxwOuv3IXsZY/k2KlSD1cxaqqqYKIbT3wumacHzw9ccXViary7h
 7WpnN3qsxrvjobMnPG2GHBsrYvEXA3CQMXmMXPxyZ+E9h16fO9PtlTnFbyJ2Wp93DWEy644Dham
 ksC5V7kwxZbJeB+aCR7G5C2eX6h2eGOu9r4TEHYJcOnDh+xO82ZD/INQcTm7aiwf1/RLmlEPFm4
 JuGJDuOeuQdODlk2UmvuYLpek3/uyAlWqccK75Ys5WLXeBzRZSbBrM/UbfmzTu3VKlcidcQT89n
 lTATSFxHT1ESWEcMJdqb2i2ob4ZyJ7Sls9x/Ex02wP08sIm/o6X/3zHsLMcmaKapNhO3iM9qRoN
 Ixx5Tj5Xs6JrrBl6o/p31GLD4343PpSm7O8ZozA4NDdAEYujC11GDJC6MGT2jb/gkLB7/skaPr6
 zSZWEhlQQKT+85QEf7ya1qSWC7eyAZ9+7b52ygO1oexi7Sk5Wvi+yDBmaZmGKzVJtHm3InBuKCa
 dBepvNtrpnnR7sht8xb4WYhDjQ3hWjKNZU1ISOmetFwg=
X-Received: by 2002:a05:6a00:6f9b:b0:8e0:916d:c6f2 with SMTP id
 d2e1a72fcca58-8ef4e284b9dmr2420654b3a.3.1797341385057; 
 Tue, 15 Dec 2026 05:29:45 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([123.116.41.212])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef887666e9sm2124971b3a.22.2026.12.15.05.29.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:29:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 0/3] hw/riscv: add SDHCI support for K230
From: Junze Cao <caojunze424@gmail.com>
To: Xin Xie <xinxie908@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Chao Liu <chao.liu@processmission.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Weiwei Li <liwei1518@gmail.com>
In-Reply-To: <20260729105904.272939-1-xinxie908@gmail.com>
References: <20260729105904.272939-1-xinxie908@gmail.com>
Date: Tue, 15 Dec 2026 21:29:34 +0800
Message-Id: <179734137466.5774.18153913382773095690.b4-review@b4>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=caojunze424@gmail.com; helo=mail-pf1-x430.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 29 Jul 2026 18:59:00 +0800, Xin Xie <xinxie908@gmail.com> wrote:
> The Kendryte K230 contains two Synopsys DesignWare Core Mobile Storage
> Host Controllers. The K230 machine currently exposes their MMIO ranges
> as unimplemented devices, so software cannot access SD storage.
> 
> This series adds a K230 SDHCIv3 model based on the generic SDHCI model.
> The model reuses the generic commands, PIO, SDMA and ADMA2 data paths
> and provides the K230 0x1000-byte register layout. It implements the
> documented capability and reset values, read-only Preset Value and
> extension pointer registers, writable backing storage for most PHY and
> vendor registers, and an always-ready PHY_PWRGOOD status bit required by
> the K230 SDK reset sequence. It is worth noting that K230 documentation
> describes an SDHCI v4.20 controller, while the generic QEMU SDHCI does not
> support ADMA3. So this model reports v3 and does not advertise ADMA3.

Hi Xin,

Gentle ping on this series -- do you still have time to follow up on it?

If you are busy or no longer plan to work on this, would you mind if I
pick it up, address the review comments, rebase it onto current master,
and send a v2 (keeping your authorship and Signed-off-by)?

Thanks,
Junze

-- 
Junze Cao <caojunze424@gmail.com>

