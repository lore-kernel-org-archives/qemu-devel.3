Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6417606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:31:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3LA-0006TF-J9; Mon, 30 Nov 2026 10:30:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xY3L3-0006Rs-BQ; Mon, 30 Nov 2026 10:30:46 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xY3L1-0001IQ-2y; Mon, 30 Nov 2026 10:30:45 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwCX7dyXlg1rNUo4Ag--.17241S2; 
 Mon, 30 Nov 2026 23:30:31 +0800 (CST)
Received: from [192.168.31.147] (unknown [113.246.117.166])
 by mail (Coremail) with SMTP id AQAAf8DwsHOOlg1rdLkBAQ--.48158S2;
 Mon, 30 Nov 2026 23:30:26 +0800 (CST)
Message-ID: <ef30e129-16a2-40c4-8df9-f776eb1e901a@phytium.com.cn>
Date: Mon, 30 Nov 2026 23:30:22 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: bin.meng@processmission.com
Cc: pbonzini@redhat.com, peter.maydell@linaro.org, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
References: <20260908104159.1621764-2-bin.meng@processmission.com>
Subject: Re: [PATCH v2 01/32] hw/arm: Add Phytium E2000 SoC and Phytium Pi
 machine
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <20260908104159.1621764-2-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwsHOOlg1rdLkBAQ--.48158S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAPBWsMfUgcLAAUs9
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW7WF1fKr1fXF4fGw4DJFy5Jwb_yoW8WF15pr
 4xWa95XFs7JF45Xa4xKw40kay0ga1DJan8W34qq3ZYv3Z5W34kZF4v9r15KasxXw4rG3W3
 K3ZFyF1YkF1DZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
 UUUUU
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=tangtao1634@phytium.com.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +static void phytium_e2000_configure_cpu(ARMCPU *cpu, + 
> PhytiumE2000CPUModel model) +{ + ARMISARegisters *isar = &cpu->isar; + 
> + define_arm_cp_regs(cpu, phytium_e2000_cp_reginfo); + + switch 
> (model) { + case PHYTIUM_E2000_CPU_FTC310: + /* FTC310 cores identify 
> with the FTC303 part number */ + cpu->dtb_compatible = 
> "phytium,ftc310"; + cpu->midr = 0x700f3034;
Hi Bin,

I met this compilation error.

qemu/hw/arm/phytium_e2000.c: In function ‘phytium_e2000_configure_cpu’:
qemu/hw/arm/phytium_e2000.c:253:12: error: ‘ARMCPU’ {aka ‘struct 
ArchCPU’} has no member named ‘midr’
   253 |         cpu->midr = 0x700f3034;
       |            ^~
qemu/hw/arm/phytium_e2000.c:260:12: error: ‘ARMCPU’ {aka ‘struct 
ArchCPU’} has no member named ‘midr’
   260 |         cpu->midr = 0x701f6643;



It seems that midr has been moved out from ARMCPU [1]. This series 
predates this MIDR change, so the two assignments can be updated during 
rebase.


Thanks,

Tao


[1] 
https://github.com/qemu/qemu/commit/e96b5ebbdf65ac039908d8be51081d7e834d57f0


> + SET_IDREG(isar, ID_AA64ISAR0, 0x00011100012120); + cpu->isar.mvfr0 = 
> 0x10110222; + cpu->ctr = FIELD_DP64(cpu->ctr, CTR_EL0, L1IP, 2); /* 
> VIPT */ + break; + case PHYTIUM_E2000_CPU_FTC664: + 
> cpu->dtb_compatible = "phytium,ftc664"; + cpu->midr = 0x701f6643; + 
> SET_IDREG(isar, ID_AA64ISAR0, 0x00000100012120); + cpu->isar.mvfr0 = 
> 0x10111222; + cpu->ctr = FIELD_DP64(cpu->ctr, CTR_EL0, L1IP, 3); /* 
> PIPT */ + break; + default: + g_assert_not_reached(); + } +}


