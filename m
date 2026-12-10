Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CD0606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:17:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbd5B-0001pB-1k; Thu, 10 Dec 2026 07:17:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xbd4v-0001oW-D0; Thu, 10 Dec 2026 07:16:54 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>)
 id 1xbd4r-0001kx-9g; Thu, 10 Dec 2026 07:16:52 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8CxQNEnmBprTWInAA--.4145S3;
 Thu, 10 Dec 2026 20:16:39 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJDxBc0nmBpr5o07AA--.22625S2;
 Thu, 10 Dec 2026 20:16:39 +0800 (CST)
Message-ID: <32e5fd70-deef-4ce0-ae9d-2d6a4eb32f7f@loongson.cn>
Date: Thu, 10 Dec 2026 20:18:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] hw/loongarch: Restore native PCIe hotplug
To: Hao Wu <wuhaoce@163.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Song Gao <17746591750@163.com>,
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 "Michael S . Tsirkin" <mst@redhat.com>, Igor Mammedov <imammedo@redhat.com>,
 Ani Sinha <anisinha@redhat.com>
References: <20261210020605.7-1-wuhaoce@163.com>
Content-Language: en-US
From: Bibo Mao <maobibo@loongson.cn>
In-Reply-To: <20261210020605.7-1-wuhaoce@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJDxBc0nmBpr5o07AA--.22625S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7WFWrZrW3trWfAw4DXr1xXrc_yoW8Ar4rpr
 WFvrnxtr1xGr1xGa4jga4FqFn7JrsrArZrXF4qy343CFs8CryqvryFqFZ3Ja43A3ZYgFyI
 v3WkG348ZFyrZFcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv
 67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64
 vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
 jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2I
 x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
 8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
 0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j0FALUUUUU=
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hao,

There is similar patch located at
https://lore.kernel.org/qemu-devel/20261209030334.760670-1-maobibo@loongson.cn/

Since the DSDT ACPI table is modified also, I do not know whether it is 
suitable to port to qemu-stable version.

Regards
Bibo Mao

在 2026/12/10 10:05, Hao Wu 写道:
> Restore native PCIe hotplug control for the LoongArch virt machine.
> Commit 1136309df5e3 made the common GPEX ACPI code use the
> pci_native_hotplug flag, but LoongArch did not set it. Consequently,
> _OSC stopped granting PCIe hotplug control to the guest.
> 
> The series first allows the expected ACPI differences, sets the flag,
> and then updates the four affected DSDTs and removes the allowances.
> The only AML changes are the _OSC control mask (0x1E -> 0x1F) and
> its corresponding table checksums.
> 
> Testing on this master-based series:
> - LoongArch system emulator and bios-tables-test built successfully.
> - All five LoongArch ACPI tests passed with no allowed differences.
> - All three patches passed checkpatch with no errors or warnings.
> 
> Hao Wu (3):
>    tests/acpi: Allow LoongArch PCIe hotplug capability changes
>    hw/loongarch: Restore native PCIe hotplug support
>    tests/acpi: Update LoongArch tables for native PCIe hotplug
> 
>   hw/loongarch/virt.c                           |   1 +
>   tests/data/acpi/loongarch64/virt/DSDT         | Bin 4351 -> 4351 bytes
>   tests/data/acpi/loongarch64/virt/DSDT.memhp   | Bin 5572 -> 5572 bytes
>   tests/data/acpi/loongarch64/virt/DSDT.numamem | Bin 4357 -> 4357 bytes
>   .../data/acpi/loongarch64/virt/DSDT.topology  | Bin 4653 -> 4653 bytes
>   5 files changed, 1 insertion(+)
> 
> 
> base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c


