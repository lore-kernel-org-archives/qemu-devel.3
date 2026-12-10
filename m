Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB167606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esErnucF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fla2KNHy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbhTH-0004Go-Kt; Thu, 10 Dec 2026 11:58:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbhTG-0004Ga-DB
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:58:18 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbhTE-0005j0-8V
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:58:18 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BADUDh51282625
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 a3S9+wZO+2KypfeDC3IcVWvR5qlo4jHc6+KRRumkwDs=; b=esErnucFpMTogFa6
 Zr+A7Rp13zcUKDI49/Y6L4qehtdrGtjG4zM/HYuhp3aKFUjASP8/G6P0zPsOr3PM
 e1Vq819jlDnUQvnCY4cFteKFoSUmsfP1WIjLKNGlbonGksBLjVGxHD6/fDlRK6HI
 s4ahLvHlvN4wAi+fnn3PIXrznkpKKdYujMvNSi2otxu7XFRIYF/wNKLyFn4caKn+
 tL86f1VzAITPN1e6uED5O5haXvee4OboQcdUe3MPIRLn6HJO4HeWqOsKZ6kN2zKB
 /3n4tG5zAaA2YmQAkLuh23vVPR9REOQTrVTZITR1AkWPjRNvDA9PnTlXQXikB/9Z
 es3Z6g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1693ph-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:58:12 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3869accaac2so895817eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796921892; x=1797526692; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=a3S9+wZO+2KypfeDC3IcVWvR5qlo4jHc6+KRRumkwDs=;
 b=fla2KNHy3vusxhcqJMvjNvqKV1IFTLuOhRf/4w4m6CNvBQRe9pQRnaFxr5hMuaEJLA
 G/ckEewObHYszbUsT0UKXUsEk1CkUhgLgyvyHPNDo+kvXRH49xpNADct+0V7LPXiCfkC
 oxBlq4Ge2h6QhJqI2yqAGzDUX/pI1Dy/+mBoP5tZgRwnSVVCjiGzJYmgn5gf8YYB5var
 OcnWwtHVqloNnaES8HxMPlgT/rw0Z7AzmbrwiCwYAuzNgPQshxV6w3hV4UljPeX4xE+a
 t+S3MmgM57S9EljPqEN7tCGstYzxWbH+2z9g/zpnnbmTabARvfLYN7VrN0ks9TFNLLmD
 UTfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921892; x=1797526692;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a3S9+wZO+2KypfeDC3IcVWvR5qlo4jHc6+KRRumkwDs=;
 b=cMiH/Q4vP8FcfjmCMKJQMKydvzDR/rE1zIw2M1PkwCw5XkwxVg/qa56jJmCRCgIyHd
 3KlxaF2tBqU37zZLDkTAUOAYi2ppRf6XUstY6YIvqsHTMZocAxu0tZ0i5sYEmOzMyGQ2
 TPKQd3a5q0o4lHnxPti0Tm/deW+3f2KHk4/dk3C6hrntRB8EgqItQ9lq4fnMi/gZ/ORL
 dQepY8tGVUelIJ57uL6cPKd6K6Lz8h5gyj7CE/BeMIeRXX/BuC6JFofYdJRm9683jSUp
 yEP/MSbPrxHpuGH7SvoqaZFKYs+fhgsHMEA+46oJ2kq0RIkWjGgVWdpESfeIywI3VnRB
 +KxA==
X-Forwarded-Encrypted: i=1;
 AL+hErEnTnWdfrjQ1Mj9tzf55jo8MxZeH732o/9PrlqS4amXjcesg4aOHHc0NCOrXwKMMDg21IJDeKgPlh4X@nongnu.org
X-Gm-Message-State: AB4q+uHwc5iz9/kj3NWv3cplQme/jBZF2m0V9bxcXgwrQAveiN/l3rLa
 80adfREORu0Ob2sU/Feaiiz/+QNP5jc6vMWvHyVfHATDK91ikczmsPiSoI91DOFzllVDnSghjd7
 FJnYLK0z43c8hD6Cv62ehn/UkNFcsIGZd+4CiLo9klBfZwMVk/jIj4TGoCw==
X-Gm-Gg: AZFdTZdgMOkZ15lZjDE3c0AsDwlzRAx/mrqz2rW92GnzfE1rxHJbEnxQyPzLLJ6AodV
 LytLd3PDgwsntJZyCFSV051NZFYY+hdavcOSOkzhVRS43ABQWGeCnsN7qc6eA13wmyTOLVhw+fi
 a5BgivvloMBxw2rZ5XIATh6i0iVR2Gb3o4xlMiYxq9JpLmMRBSiUonva+5nqdV/TYKamtkh6Map
 JWDCi2weHGXHo5edqMoJ3RUcQ3fmsJFqWYECnnO3M+2WpvFDd1h/Al7l1vffFXnDTsPJMYJqG3I
 y5cq/I8KORN7QM32shIl+TowWo438uXPA8FBOeGjREyKYkGzpI2CKev3f4G6gXbEbTezveuHaZn
 TZhQzLztLJn/xPWpWTe2ZBImFF4kCLyLD8oFIXggJTNXKm6cZfK2C3EVPwddVc0e+GN7EHbaI7W
 /gpMczH7cPmGhQU1eoMmX6o6ILkOHgFVczyDZyZId7jZk=
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id
 5a478bee46e88-389ccb165b0mr4645739eec.11.1796921891831; 
 Thu, 10 Dec 2026 08:58:11 -0800 (PST)
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id
 5a478bee46e88-389ccb165b0mr4645703eec.11.1796921891049; 
 Thu, 10 Dec 2026 08:58:11 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befbcd8esm21361828eec.21.2026.12.10.08.58.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 08:58:10 -0800 (PST)
Message-ID: <4255182a-55f1-4b36-a116-cb00352894ae@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 08:58:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>, qemu-devel@nongnu.org,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
 <9f80b5f4-e793-4f14-8006-185dd575b05a@oss.qualcomm.com>
 <CAFEAcA_7sSKn1uV98mStiHUhRQgKXiJ8AahoZquN0yW+RMzu3w@mail.gmail.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAFEAcA_7sSKn1uV98mStiHUhRQgKXiJ8AahoZquN0yW+RMzu3w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX1nrQaE/gtTBw
 VeSMIuBz6h4s1hkFjRF9ZAo5iZwml10w2mKDkAxQkO9bcpiJRWyvOJ0BWrMJFvHM7ks1VKa9ewM
 O6bqwrP3ey4emLh9VfAr3sJVcUz6zX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX0bgUgZ9HuTPn
 +1gWmrZBEsnUKNwo0hMZaUkOCyqRRbJA3/2VW5eNqgX5bfFZbEAXCd3bzvspExbbbrYHMZTCJ5c
 06JeJuUT5lzNb54b3Naz91zMutuEUGD3cxQuMwLLZ5FO8AoYB34BN0IiFpYp5oBEOJSyUZkeRio
 jhnaAKEw9+VwyHjqsku95THA/UF3uK/B41/zFVSuhgrQqPKTTKzotDAx41NOHY/Fx1MBw1FYwoS
 Dddc85NFpsi7ysNVBPQcY28JwscEbIfNIVn0SYlYHq3jfOE9zCX7i3rBZhZ/vFYcy8S3a0wusaQ
 zeNeLtPdRSZTnB5w58hHDsgUVUtO5WGCf5pYR/gXXVp0yVO/QCPVZPf6PA8sbpSXtQsY4n/vjoF
 6RDi0gYqdQl+XMgvZHzYMzKkB4PHtHn98iaUvgTS6GxxLKCGDZTXea5BlQyrDzJkR35b+TTdM2p
 vL9+qADr04/amwwEo/Q==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ada24 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=64Cc0HZtAAAA:8 a=j54LiqevjDkGy5Phbe8A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: eBXaLBvLfejSAylmABNHI2nPADQ7aV0G
X-Proofpoint-ORIG-GUID: eBXaLBvLfejSAylmABNHI2nPADQ7aV0G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100067
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/2026 8:45 AM, Peter Maydell wrote:
> On Thu, 10 Dec 2026 at 16:24, Pierrick Bouvier
> <pierrick.bouvier@oss.qualcomm.com> wrote:
>>
>> On 12/10/2026 2:26 AM, Peter Maydell wrote:
>>> On Wed, 9 Dec 2026 at 12:25, Mark Cave-Ayland
>>> <mark.caveayland@nutanix.com> wrote:
>>>>
>>>> On 08/12/2026 22:57, Pierrick Bouvier wrote:
>>>>
>>>>> This series is the first step to remove address_space_memory and
>>>>> physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
>>>>> there is no notion of global memory anymore.
>>>>> The long term goal is to get rid of get_system_memory also.
>>>>>
>>>>> The plan will be the following:
>>>>> - create a private address space for each device access global memory.
>>>>> - When device is non user creatable, pass global memory region as a mandatory
>>>>>    property. When device is user creatable, keep a fallback to create the address
>>>>>    space from get_system_memory().
>>>>> - Once all the devices converted, we can add a safeguard in get_system_memory()
>>>>>    as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
>>>>>    global memory is not set, you just get an empty address space.
>>>>
>>>> FWIW I think that this is moving in the right direction, although I'm
>>>> interested to debate whether each individual device needs its own
>>>> AddressSpace.
>>>>
>>>> During some of my previous modelling work, I've been thinking about
>>>> whether a BusState should always have its own AddressSpace which should
>>>> be inherited by each device (DeviceState) that is connected to it. This
>>>> was in the context of PCI and ISA buses on x86 but the same principle
>>>> should apply everywhere.
>>>
>>> I think that where the bus we're modelling has a concept of "devices
>>> on this bus can issue memory transactions", we should typically handle
>>> that with bus-specific code. We already do that for PCI (usually device
>>> use pci_dma_write() and friends, which work by getting the AddressSpace
>>> for the PCI device using pci_get_address_space(); the AS is set up
>>> appropriately so the devices (ideally at least) see what they ought
>>> to see.)
>>>
>>> Where the device we're modelling is just something that can issue
>>> memory transactions and isn't on a particularly well-defined bus,
>>> the best way to model that is for it to have its own AddressSpace
>>> (initialized by passing it a MemoryRegion* that defines what it
>>> can see). This is likely to be the case for anything that today we
>>> model as a SysBus device. I think of this as the outgoing-transaction
>>> equivalent to the "expose some MemoryRegions" interface that these
>>> devices use for their incoming transactions. (The way an SoC or
>>> board model can wire the MRs up is very roughly modelling an
>>> "interconnect".)
>>>
>>> And for a lot of bus types, the idea of an AddressSpace isn't
>>> relevant: think of SCSI, or IDE. So baking the AddressSpace into
>>> the BusState base class is probably not the way to go.
>>>
>>> (For both incoming and outgoing sides, the support code in PCI
>>> is working with ASes and MRs under the hood, and providing
>>> bus-specific more convenient functions to the device.)
>>>
>>
>> Thanks for the insight Peter.
>>
>> Regarding the current series (and its concerned devices), do you have
>> suggestions on how to make it better?
> 
> No; I haven't looked in detail at the patches but from the
> cover letter and a quick glance through it looks to me like
> it's the right approach.
>

Ok.
Feel free to review it further when you have some time.
Since you were the first to express clearly this approach, having your
approval is important for me here.

I would like to get things in motion on this topic, and start converting
devices with frequent batches. It's a long task, but I'm confident we
can see the end of it. The bottleneck is mostly review.

> On this bit:
>> When device is user creatable, keep a fallback to create the address
>>    space from get_system_memory().
> 
> do you have examples to hand of devices that are user-creatable
> and doing DMA to the system address space? "Fall back to using
> get_system_memory()" will work, but maybe in some specific cases
> we could do something neater.
>

At least those ones are concerned:

  hv-syndbg
  vmbus-bridge
  vmgenid
  intel-iommu
  amd-iommu
  pc-testdev
  vm-launch-update
  uefi-vars-sysbus
  uefi-vars-x64
  spapr-tpm-proxy
  pnv-phb
  eTSEC
  ramfb
  virtio-*-ccw
  virtio-*-device
  vfio-ap
  vfio-ccw
  vhost-*
  pvscsi
  usb-ehci
  macio-oldworld
  macio-newworld
  iommu-testdev
  virtio-iommu-pci
  riscv-iommu-pci
  vfio-pci
  vfio-user-pci

There are probably specific cases (virtio, vfio, iommu).
The point is that as long as at least one device keeps using
address_space_memory, we can't progress further.

That's why I would first focus to replace address_space_memory with a
private address space from get_system_memory(), and then work further to
remove this dependency.

Unlocking this first step would allow to work on heterogeneous, since
get_system_memory can trap in this case, which would help to know what
is going to work or not.

> thanks
> -- PMM

Regards,
Pierrick

