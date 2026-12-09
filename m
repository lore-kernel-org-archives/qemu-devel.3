Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48898606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e0ESd+qS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OVTNeM9X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbLM6-00045V-LJ; Wed, 09 Dec 2026 12:21:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbLM0-00044V-1C
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:21:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbLLx-0007R1-Oi
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:21:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796836876;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=oWysXtPfexmA93XDakHqNXuH3LhkJivhMCHdJAfrHlU=;
 b=e0ESd+qSj7aU3Tg038FDYfWTx1fvq6QKsd40alFBhDaWYp+0+Sypz3w3Jryg4fEpECW7sw
 4aVco6nRX/ln/eeF5L9GteOiKPROlDBO5sts1Sp60EZokr5MgT0UkaqQt5Oq5keI1gZtqM
 U9C67YzxYz9lL4I0b6H/s/cRWU1itQ0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-648-IAxBDVPjNBeQMq1wbq0C-w-1; Wed, 9 Dec 2026 17:21:14 +0000
X-MC-Unique: IAxBDVPjNBeQMq1wbq0C-w-1
X-Mimecast-MFC-AGG-ID: IAxBDVPjNBeQMq1wbq0C-w_1796836873
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bb6bac1e84so9511215e9.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 09:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796836873; x=1797441673; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oWysXtPfexmA93XDakHqNXuH3LhkJivhMCHdJAfrHlU=;
 b=OVTNeM9XQtpTBzWH3nfXDa95NL7QeAnIhSHrD+BgZi85PufRFfsX7GkVnYLp6DpE3o
 KuGhl+62/0t7Pm0dMENImWU+hU64zyYAP1wWFAZ4UzXFWjN4twt2g4l49EvchfvC77xE
 Db/wYpUBRk/GD03RwgNa9GLX/WRS0UJLWZeVFERGZXki4sgh9mTB+pD0E0DcFGl6cz/Z
 xjXC5G8WGO9rh0+hqiKWfcPTAyXrnNXhdeNtMPJv9rLYHKNeVZ7LE/ZkgAgw4xuM6lty
 /8R8b1oIw3zhxR94gHy7ca5sT3lon/P7R3Macu0ut5wrTK1MbiXNyrgpoVAG0bHNmrwW
 wD8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796836873; x=1797441673;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oWysXtPfexmA93XDakHqNXuH3LhkJivhMCHdJAfrHlU=;
 b=SnmeJ1cU4iLzUfz0LrRdrGcOoLLaImt5kVrBAbalWgKkAGbsi9JTGbbc67A66hGI9M
 t2C4FL7emhxtikm8oQjCJxHrUWiSXzN5p+IvwyDb9e7hsJusP92nZBc2ByP5Yrvshkg5
 SoH48ptXOFBPLzjDyqHeDdAnI3l3cjDG/Pr6QD0KUPA/jjifXw4ycZg1uhWyZU7NijEf
 R9SPjrN7PybOVJbi+VsH+P+ipHWXuetu++QtbMwLknLeHSzzTKnAN/28ZEqpyZzcEMBP
 XDFocNrU9YBthRcuoLlC7MhqdpNu9IsZJ8ChBuDKBFpOh9An5t1f5suh6Du4prQuqOWW
 Qx8A==
X-Forwarded-Encrypted: i=1;
 AL+hErGWA06YTL96ylLJ3U/Jduld/C0fYHvEtz6ghiP0fFxuA0CcmMx2up3MxWGtMARC4Ozw8TGNqQjVgSuQ@nongnu.org
X-Gm-Message-State: APuU4Z/zU416VrLDPyjuFRi8VX/wIL+dkt9dDw7s6D9L/Uvb19RN77/s
 ZakC8GtKfpSdmerZ7mM6xFdQemzfWw0QKf/B2G4mdoQUEPlrhoAUttcBo0Xvh8MYIVb/3uo5uKF
 f/evqth24rG175mTdrE2vARUpZNH5c86rNhlxvPkUuCvxoxB6ga86PZtW
X-Gm-Gg: AZFdTZfg+X53siEwORjfezUCsEhqhwtV4MPckYL9Mt6ekYvDokceLVnY6hh7SQaN/Kf
 4HSRDVepx44sljzCG1mti+SQfFaRUjhZw7o+J3QiXrajPDl8eXHj5w7w44YF7B6Apa3kU5Ju44t
 Bgk8T8AbUJYih0kzE6uju0E6J3vCtSh0gRdKLcmKTKWJdKEosjBYWl+dIamQJzs/S+LbKR4qyLR
 Q7PB4Br4LuL0wzAchkhT7Y3Ahj6W2WXmw4WdItxcCI285hCtZJPuARbowqZ/mQJvkWIulucPQQ2
 D0fjI/fC6BVXKazqmDyb6sUSKDUxWgmbhMeHM7zRhh1RNuUe9smE9iqRiyES2vnSFHgbgZ2jmAb
 tsLSD+oZa3jz759EPi+NaRKQVIPAXKUgrTBocarI1KCuqhdP5RyyRMNjJ5LhDKgSyL19L5GrJaC
 36GPPY9Vp3blQg/Zo=
X-Received: by 2002:a05:600c:1d03:b0:4a1:7e77:c382 with SMTP id
 5b1f17b1804b1-4bc0ed0539emr62208175e9.5.1796836872971; 
 Wed, 09 Dec 2026 09:21:12 -0800 (PST)
X-Received: by 2002:a05:600c:1d03:b0:4a1:7e77:c382 with SMTP id
 5b1f17b1804b1-4bc0ed0539emr62207495e9.5.1796836872210; 
 Wed, 09 Dec 2026 09:21:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a02e58esm1392935e9.14.2026.12.09.09.21.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 09:21:11 -0800 (PST)
Message-ID: <079ac72f-8a2e-4174-9ffe-47b8bdde12ad@redhat.com>
Date: Wed, 9 Dec 2026 18:21:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 00/35] hw/arm/smmuv3: Support Secure state for SMMUv3
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>,
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>,
 Eric Auger <eric.auger@redhat.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao,

On 11/14/26 4:46 PM, Tao Tang wrote:
> Hi all,
> 
> This is v6 of the Secure SMMUv3 series.
> 
> Many thanks to everyone who reviewed the earlier versions. This version contains
> 35 commits in total. Most of them are confined to the Arm SMMU model. But a few
> commits also touch the PCI device model, and the virt machine model.
> 
> Secure Stage 2 is not implemented. Secure STEs which enable Stage 2 are
> rejected with C_BAD_STE. Realm and Root programming interfaces are outside the
> scope of this series.
> 
> 
> Commits layout:
> ---------------
> The commits are roughly grouped as follows:
> 
> 1. (#30, hw/pci only) Add a PCIDevice "sec-sid" property so boards can mark a
>    device's SEC_SID (system integration knob).
> 2. (#1-2, #31-35) Core data-structure and plumbing refactors.
> 3. (#3-8) Introduce SEC_SID through caches, notifiers, and helpers.
> 4. (#9-12) Page table walk related updates (e.g. NSCFG/PTE helpers).
> 5. (#13-20) EVTQ/CMDQ handling and invalidation paths.
> 6. (#21-29) MMIO/register access checks and architectural corner cases.

For the follow-up, Mostafa and I strongly suggest you to send a separate series for fixes of existing code:
I think this matches those 21 - 29. Or if you prefer put those at the beginning of the series so that can be pulled first by Peter.

Most of the comments are non controversial I think and this looks already in a pretty good shape. Though I have some questions/comments on "[PATCH v6 31/35] hw/arm/smmuv3: Select sec-sid from PCI property and validate SECURE_IMPL" and you need to get approval from Michael on "[PATCH v6 30/35] hw/pci: Add sec-sid property to PCIDevice"

Please try to respin quickly so that we keep the momentum and we don't forget everything about the series between 2 respins ;-)

Thanks

Eric


> 
> 
> Changes since v5:
> ----------------
> - Split the invalidation and register-check patches, separate secure-impl
>   from migration, and move S2 walker changes into the page-table walk patch.
> - Add fixes for Secure S1 VMID tagging (#18) and ATC_INV checks (#20).
> - Validate sec-sid in the PCI setter, reject incompatible devices through
>   the PCI IOMMU check, and refresh SEC_SID on device reuse.
> - Wire Secure IRQs on virt and sbsa-ref, and update CMDQV IRQ indexing.
> - Document secure-impl and preserve the previous default for older
>   machine types.
> - Drop the temporary [NOT-MERGE] Hafnium bring-up patch.
> 
> 
> Testing notes:
> --------------
> - Testing MMIO accesses
> I also tested Secure-bank register reads and writes using Hafnium
> firmware as described in [1].
> 
> - Testing DMA translation
> I integrated this series with the latest RFCing QTest memory-attribute
> extensions from [2]. The test integration also includes the iommu-testdev DMA
> readback fix and the SMMUv3 security-space tests. It is available in [3].
> 
> All five SMMUv3 test cases passed:
> -- Non-secure Stage 1.
> -- Non-secure Stage 2.
> -- Non-secure nested translation.
> -- Secure Stage 1.
> -- Secure Stage 2 rejection with C_BAD_STE.
> 
> The first three cases has upstreamed. For the last two cases:
> 
>     QTEST_QEMU_BINARY=./build/qemu-system-aarch64 \
>       ./build/tests/qtest/iommu-smmuv3-test --tap -k \
>       -p /aarch64/iommu-testdev/translation/secure-s1-only
> 
>     QTEST_QEMU_BINARY=./build/qemu-system-aarch64 \
>       ./build/tests/qtest/iommu-smmuv3-test --tap -k \
>       -p /aarch64/iommu-testdev/translation/secure-s2-only-bad-ste
> 
> 
> The patches also available at [4]. The CI [5] passed with warnings from two jobs,
> which also occured in upstream CI.
> 
> Best regards,
> Tao
> 
> [1] https://hnusdr.github.io/2025/08/09/Test-Secure-SMMU-with-Hafnium-ENG/
> [2] https://gitlab.com/TaoTang/qemu/-/tree/series/qtest-secure-v6
> [3] https://gitlab.com/TaoTang/qemu/-/tree/integration/secure-smmu-v6-qtest
> [4] https://gitlab.com/TaoTang/qemu/-/tree/series/secure-smmu-v6
> [5] https://gitlab.com/TaoTang/qemu/-/pipelines/3065596056
> 
> Tao Tang (35):
>   hw/arm/smmuv3: Introduce Secure registers
>   hw/arm/smmuv3: Introduce banked registers for SMMUv3 state
>   hw/arm/smmuv3: Thread SEC_SID through helper APIs
>   hw/arm/smmuv3: Track SEC_SID in configs and events
>   hw/arm/smmu-common: Add security-aware address space selector
>   hw/arm/smmuv3: Plumb transaction attributes into config helpers
>   hw/arm/smmuv3: Reject Secure STEs with stage-2 enabled
>   hw/arm/smmu-common: Key configuration cache on SMMUDevice and SEC_SID
>   hw/arm/smmu: Add PTE NS/NSTable helpers
>   hw/arm/smmuv3: Store CD NSCFG in TT info
>   hw/arm/smmu-common: Implement Secure state handling in ptw
>   hw/arm/smmuv3: Tag IOTLB cache keys with SEC_SID
>   hw/arm/smmuv3: Pass sec_sid into cmdq consume path
>   hw/arm/smmuv3: Make evtq producer use SEC_SID
>   hw/arm/smmuv3: Limit IOMMU notifications to Non-secure targets
>   hw/arm/smmuv3: Scope configuration invalidation by SEC_SID
>   hw/arm/smmuv3: Scope IOTLB invalidation by SEC_SID
>   hw/arm/smmuv3: Fix VMID tagging for Secure stage 1
>   hw/arm/smmuv3: Keep accelerated invalidation Non-secure-only
>   hw/arm/smmuv3: Fix ATC invalidation command checks
>   hw/arm/smmuv3: Make GERROR_IRQ_CFG registers RES0 without MSI
>   hw/arm/smmuv3: Ignore CR2 writes while the SMMU is enabled
>   hw/arm/smmuv3: Guard stream table register writes
>   hw/arm/smmuv3: Guard command queue register writes
>   hw/arm/smmuv3: Guard event queue register writes
>   hw/arm/smmuv3: Determine register bank from MMIO offset
>   hw/arm/smmuv3: Route IRQ and GERROR handling by SEC_SID
>   hw/arm/smmuv3: Implement SMMU_S_INIT register
>   hw/arm/smmuv3: Harden security checks in MMIO handlers
>   hw/pci: Add sec-sid property to PCIDevice
>   hw/arm/smmuv3: Select sec-sid from PCI property and validate
>     SECURE_IMPL
>   hw/arm/smmuv3: Reject IOMMU notifiers for non-NS devices
>   hw/arm/smmuv3: Initialize the Secure register bank
>   hw/arm/smmuv3: Add the secure-impl property
>   hw/arm/smmuv3: Migrate the Secure register bank
> 
>  docs/system/arm/virt.rst       |   11 +
>  hw/arm/smmu-internal.h         |   13 +
>  hw/arm/smmuv3-internal.h       |   39 +-
>  include/hw/arm/smmu-common.h   |   80 ++-
>  include/hw/arm/smmuv3-common.h |   71 +-
>  include/hw/arm/smmuv3.h        |   44 +-
>  include/hw/arm/virt.h          |    1 +
>  include/hw/pci/pci_device.h    |    3 +
>  hw/arm/sbsa-ref.c              |    8 +
>  hw/arm/smmu-common.c           |  426 ++++++++++--
>  hw/arm/smmuv3-accel.c          |   77 ++-
>  hw/arm/smmuv3.c                | 1184 +++++++++++++++++++++++---------
>  hw/arm/tegra241-cmdqv.c        |    6 +-
>  hw/arm/virt-acpi-build.c       |    3 +-
>  hw/arm/virt.c                  |    7 +
>  hw/core/machine.c              |    1 +
>  hw/pci/pci.c                   |   48 ++
>  hw/arm/trace-events            |   37 +-
>  18 files changed, 1597 insertions(+), 462 deletions(-)
> 
> --
> 2.34.1


