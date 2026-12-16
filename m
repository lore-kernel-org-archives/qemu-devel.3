Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44777606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=o2Ukc0lV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlN3-0007na-OB; Wed, 16 Dec 2026 04:32:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>)
 id 1xdlN0-0007me-Pr; Wed, 16 Dec 2026 04:32:22 -0500
Received: from smtpout1.mo2.mail-out.ovh.net ([79.137.123.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>)
 id 1xdlMx-0001hC-2y; Wed, 16 Dec 2026 04:32:22 -0500
Received: from director5.derp.mail-out.ovh.net
 (director5.derp.mail-out.ovh.net [79.137.60.225])
 by mo2.mail-out.ovh.net (Postfix) with ESMTPS id 4jq7wj6tbtz41gW;
 Wed, 16 Dec 2026 09:32:05 +0000 (UTC)
Received: from director5.derp.mail-out.ovh.net
 (director5.derp.mail-out.ovh.net. [127.0.0.1])
 by director5.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <jamin_lin@aspeedtech.com>; Wed, 16 Dec 2026 09:32:05 +0000 (UTC)
Received: from mta2.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.164.204])
 by director5.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jq7wj2VC7z6M4L; Wed, 16 Dec 2026 09:32:05 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.6])
 (Authenticated sender: clg@kaod.org)
 by mta2.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id E2DE594229A; 
 Wed, 16 Dec 2026 09:32:04 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-103G005d9c2cb5a-146a-4c71-be6a-34973f391a34,
 DB545A07BDB28B900FB8AB683097910688869C85) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.66.77.115
Message-ID: <e6a5b346-e6e3-471d-8ced-7e6c41902001@kaod.org>
Date: Wed, 16 Dec 2026 10:32:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/11] Add SSP/TSP power control and DRAM remap support
 for AST2700
To: Jamin Lin <jamin_lin@aspeedtech.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Kane Chen <kane_chen@aspeedtech.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 "open list:ASPEED BMCs" <qemu-arm@nongnu.org>,
 "open list:All patches CC here" <qemu-devel@nongnu.org>
Cc: Troy Lee <troy_lee@aspeedtech.com>
References: <20261124055150.1328856-1-jamin_lin@aspeedtech.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261124055150.1328856-1-jamin_lin@aspeedtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 6527123236335365235
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGVnNbkzAoXhknoR8qzz51w9+33GOBV55WnDMCld+1blLpZzV+kSB60y9SeY+QDVb+n9hoiMFeZ0hHKyeejMwwAn0g+tahrpOAT46wuQZ9hz06UvOeKDQgYKWvDFAM49mpzwTEtL9ryhzmJAYR6PZmbWftoti6qBmrrjOUhBfkpWGXQlxRkylnnZOf+kxwel+ihpm4aeclp2rWBHmlV6ticakUDl4FDQn7wUuiBv1bIp9FaOk8JLi8hZIBDbi/Vu4s3SFqaNc84GJINoV3AKdHdraMIz2cd3csjJCk5UgsrTxN7G9Oj1fqYgoe24+t0NM3TNqLbkQ7s/wXCDXHw6aQMTCg8gtXzC3dIVfQ4J5+zsrryjPA9n/OEItOUmabmBBZo4Yt+SxbE6YTiYfwiAlF8zezze1yw6xs9/ATQdqCuubpA/u57n9JL2TN1ZYYHHWRgLb29ux/t2f04mtUPGL6rGNs9GNr2erAXDAzpuTRdk308H4CykSaM4gOi2FRXQzzDKiyCzkfbDdRJCgg4oz8c/oYt2H8lccbRDD7yA3vDbw6tdtG8FMoxev5avOgdoQBnngOTehRDg/NTMXjSIQK+N87PqoibHjsndMFgcZPw61lJXP+TvP2jzh+ZnDs85XMEoaRPDx6GgjLjedxgSdvrWyWB9+LbnDT5XJErWqdu6A
DKIM-Signature: a=rsa-sha256; bh=64S7GOIkHAc94jJvbFLOucwbTGgPMgUPFOOUUaMEQ9k=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1797413526; v=1;
 b=o2Ukc0lVmZBSRxCU7RvlTdUertB/OnXaP+i1C7EUdDAF7Vz9TOAXXAe7bhCYpyd3NciYxWm+
 S5axdkuYu3FHROtLa21xBhgSXG2k6NYZjD4VQVvVHtoq/GTcvkSOscxNSySqIz3Xlmbfo68rVgy
 VTVwGCFH09+o8gav0hM61e7eI2cgVzEml6htBa12D4o3XNN9UahOYaDT5qo7TgRpQn6M9ZjBk4W
 FVNMWSFy7f6DNEaUCR2LQdUX+8ytUHKYIJhcG0KS/Kfe9HF1MvAtilvZMCZCsop92mrJhfOHbSj
 fvoEpBCjt+pmPz/GTadTpAdawY+seoUIyTLWTdJnWIfwg==
Received-SPF: pass client-ip=79.137.123.219; envelope-from=clg@kaod.org;
 helo=smtpout1.mo2.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/24/26 06:51, Jamin Lin wrote:
> This series improves AST2700 platform support by aligning SSP/TSP
> power and reset behavior with hardware, and enabling DRAM remapping
> required for proper firmware boot flow.
> 
> This series depends on:
> [v4,0/9] Refactor AST2700 SCU preparation for coprocessors
> https://www.mail-archive.com/qemu-devel@nongnu.org/msg1209540.html
> 
> v1:
>    1. The changes move DRAM/SDMC initialization earlier to support memory
> aliasing, add DRAM aliases for SSP/TSP SDRAM remap, and implement
> SSP/TSP reset, power-on, and remap controls via SCU registers.
>    2. With these updates, SSP and TSP can be booted via PSP and load their
> binaries from DRAM. Functional tests and documentation are updated
> accordingly.
> 
> v2:
>    Fix "make check" failure caused by both AST2700 and AST1700 realizing the same
>    TYPE_AST2700_SCU model.
>    
> v3:
>   1. Drop "Move DRAM and SDMC initialization earlier to support memory aliasing"
>   2. Support SPI/FMC FIFO Mode
>   3. Add unimplemented devices
> 
> v4:
>   1. Introduce Aspeed2700SCU subclass and separate from generic SCU.
>   2. Add separate reset handler for AST2700 SCUIO
>   3. Add AST2700 SCUIO RNG control and data registers
>   4. Share single SCUIO instance across PSP, SSP, and TSP
>   5. Fix AST2700 FC hardware strap settings
> 
> v5:
>   1. To speed up the review process, move the following patches into a separate
>      patch series, as they are not directly related to the main topic of this series:
>   
>      [v4,01/21] hw/misc/aspeed_scu: Introduce Aspeed2700SCU subclass and separate from generic SCU
>      [v4,02/21] hw/misc/aspeed_scu: Add separate reset handler for AST2700 SCUIO
>      [v4,11/21] hw/arm/ast27x0: Share FMC controller with SSP and TSP
>      [v4,12/21] hw/arm/aspeed_ast27x0: Add unimplemented Privilege Controller MMIO regions for SSP/TSP (Merged)
>      [v4,13/21] hw/arm/aspeed_ast27x0: Add unimplemented OTP controller MMIO regions for SSP/TSP (Merged)
>      [v4,14/21] hw/block/m25p80: Implement volatile status register write enable for Winbond
>      [v4,15/21] hw/ssi/aspeed_smc: Add Data FIFO-based flash access support for AST2700
>      [v4,16/21] hw/misc/aspeed_scu: Drop noisy unhandled read logs for AST2700 SCU/SCUIO (Merged)
>      [v4,17/21] hw/misc/aspeed_scu: Add AST2700 SCUIO RNG control and data registers (Merged)
>      [v4,18/21] hw/arm/ast27x0: Share single SCUIO instance across PSP, SSP, and TSP
>      [v4,19/21] hw/arm/aspeed_ast27x0-fc: Fix hardware strap settings (Merged)
>      
>    2. Add memory_region_transaction_begin() and memory_region_transaction_commit()
>       to protect the transaction.
> 
> v6:
>    1. Move the DRAM remap MemoryRegions from the SCU to the SSP/TSP
>       coprocessor state itself.
>    2. Set ssp_cpuid/tsp_cpuid directly once the SSP/TSP's armv7m core is
>       realized, instead of pre-guessing them from board code via a QOM
>       property.
>    3. Correct AST2700 SCU to SCUIO to AST1700
> 
> v7:
>    1. SSP/TSP no longer write into the SCU; the board wires the remap
>       aliases and cpu_index after realize.
>    2. Drop the redundant AST2700 SCU realize wrapper.
> 
> Jamin Lin (11):
>    hw/arm/aspeed_ast1700: Correct AST2700 SCU to SCUIO
>    hw/arm/ast27x0: Start SSP in powered-off state to match hardware
>      behavior
>    hw/arm/ast27x0: Start TSP in powered-off state to match hardware
>      behavior
>    hw/arm/ast27x0: Add DRAM alias for SSP SDRAM remap
>    hw/arm/ast27x0: Add DRAM alias for TSP SDRAM remap
>    hw/misc/aspeed_scu: Implement SSP reset and power-on control via SCU
>      registers
>    hw/misc/aspeed_scu: Implement TSP reset and power-on control via SCU
>      registers
>    hw/misc/aspeed_scu: Add SCU support for SSP SDRAM remap
>    hw/misc/aspeed_scu: Add SCU support for TSP SDRAM remap
>    tests/functional/aarch64/test_aspeed_ast2700fc: Boot SSP/TSP via PSP
>      and load binaries from DRAM
>    docs: Add support vbootrom and update Manual boot for ast2700fc
> 
>   docs/system/arm/aspeed.rst                    |  42 ++-
>   include/hw/arm/aspeed_ast1700.h               |   2 +-
>   include/hw/arm/aspeed_coprocessor.h           |   2 +
>   include/hw/misc/aspeed_scu.h                  |   5 +
>   hw/arm/aspeed_ast1700.c                       |  22 +-
>   hw/arm/aspeed_ast27x0-fc.c                    |  16 ++
>   hw/arm/aspeed_ast27x0-ssp.c                   |  31 +++
>   hw/arm/aspeed_ast27x0-tsp.c                   |  24 ++
>   hw/misc/aspeed_scu.c                          | 259 +++++++++++++++++-
>   .../aarch64/test_aspeed_ast2700fc.py          |  29 +-
>   10 files changed, 397 insertions(+), 35 deletions(-)
> 

Applied to aspeed-next.

Thanks,

C.


