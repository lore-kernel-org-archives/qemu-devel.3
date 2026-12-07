Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8AF606A69B
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=drTf0Anf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xadPe-0000Ji-LN; Mon, 07 Dec 2026 13:26:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xadPI-0000Cw-8q
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:25:50 -0500
Received: from 8.mo528.mail-out.ovh.net ([46.105.35.53])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xadPC-0001a4-Lh
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:25:46 -0500
Received: from director1.derp.mail-out.ovh.net
 (director1.derp.mail-out.ovh.net [79.137.60.221])
 by mo528.mail-out.ovh.net (Postfix) with ESMTPS id 4jjrBV4Ssfz66BW;
 Mon,  7 Dec 2026 18:25:38 +0000 (UTC)
Received: from director1.derp.mail-out.ovh.net
 (director1.derp.mail-out.ovh.net. [127.0.0.1])
 by director1.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <mrolnik@gmail.com>; Mon,  7 Dec 2026 18:25:38 +0000 (UTC)
Received: from mta7.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.109.231.166])
 by director1.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jjrBV3nWgz6McZ; Mon,  7 Dec 2026 18:25:38 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.0])
 (Authenticated sender: clg@kaod.org)
 by mta7.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 289E3204401; 
 Mon,  7 Dec 2026 18:25:38 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-99G003e6a0254d-bcb3-4717-bf51-681bb3aae10e,
 1A752642DE65443E0F43A06E821E1853070CCC1D) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <4895e9e6-8145-4326-bf8b-ea1b12b336b5@kaod.org>
Date: Mon, 7 Dec 2026 19:25:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: memory_region_init_ram_ptr() handling of sizes that are less than
 a page
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Xu <peterx@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Igor Mammedov <imammedo@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Cc: QEMU Developers <qemu-devel@nongnu.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Michael Rolnik <mrolnik@gmail.com>,
 Stefan Berger <stefanb@linux.vnet.ibm.com>
References: <CAFEAcA_77DxGK-26Z6=qx0a88Zd0KQgFjKgJc2CgTmm-iOzbsg@mail.gmail.com>
 <CAFEAcA-o9DoPL1D0-S3hpB1bT6iSNgy4zm1VZRSjcjxHkmUfiQ@mail.gmail.com>
 <awW88uEaJ2IKp-nY@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAFEAcA-PB-tPvdXc6ZMMhanN0fPi9uvGQ=XtM0h2+uxt-JnrSg@mail.gmail.com>
 <awXafWB2p8VuG_Qh@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <e020f6ed-03f5-4ed8-8926-b5f3017c7174@oss.qualcomm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <e020f6ed-03f5-4ed8-8926-b5f3017c7174@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 18023968659554938055
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFtmbF+OwTTP2OKeBBZn0ACSviO9D09n0vOS7ueZOLXWwJaxht65lmrj1KLvqiQ5wNPfbvksG/L3jyUWGfSSr42KJtMl4cBrGbcLteZPN0JNXJte9yiekT8k+d1ec+vVJESR0z6dx81JPrd91h44ALgqRy1FtEAT7Hdsh1ic/sq9beRHpsVr+aXEO14hEPqe1S7hr2gKv1zVPRP9+WWJwfdDPLqZtQMP0Vuv8NKYYEPa7bxU749iFVrGaA2YeGGutnrDKq9wIBFpbXpvzNAr2gAOWQdyzoQ411D3jA4tWrGR1o/r99vlMmgH6PU5OJRCYBQuU+nCSZtaHgs+bBcJ0lJZXKAfQQs09/l+hz/0ZMEncTIKP/bGy6DS91PemVl6eyfe3O9IXpzR1NlV+93UafxADy2IytIb0b+P67J1fVmctytgAHG9X9xlT/mfS1RvmxAGSluUiOfUTSOaKjquy/E70w8grXnm3oZRSsn65hfc2DRrdRTVuqLGle4jkzw9BJPTSehtRsrF2Nb84pNOwnBm5q7c113bINNzVoYuNwb/23lBOmZaYtqsrj+fQvZqZYixavMC1EmE2UMqw/LuPk2B0Y/b3q4qZA4gV5gvnEaky88w8MogFONWFUGlZRUijgNtLB0Hk888k3AzsIPDniQTtS5OHQvdGTDQaaGHx9pMA
DKIM-Signature: a=rsa-sha256; bh=YVVuiu06796fdFMErptdX2YXkaNwfwWPNT30AC14YrY=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796667938; v=1;
 b=drTf0AnfKzmMtA+HoIzHk/G8yUtxD3j8cGuS5kRdrnHlpjZr6evjbE8CaFh7jlORRoWoUId7
 wkR/tEpcBFmMtXIzJtIhxNblA7iwNLmu/otXUxMTmaz0ywEyRKv43Wp/+g/zoWz51PnK8YR1aHp
 62NfxXPZn+ZU9kNPJIGIMtISszM+guRoj9q8n+2Kaok7VjvynR1v6eXEbgm07w18KoAuppzqVYJ
 vPy7d3qs0M+gat/ZKdQWNv5VBORPU3n1SPNCL2qP4e9omuP/aOQT+PSohwJ6nQWsmfE/JmAVNRt
 M9NHlrlgHqNzNJBbu5EAEZdNsSzGL0OTQdMIjrPzWQ/EQ==
Received-SPF: pass client-ip=46.105.35.53; envelope-from=clg@kaod.org;
 helo=8.mo528.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/24/26 23:47, Philippe Mathieu-Daudé wrote:
> On 24/11/26 19:42, Peter Xu wrote:
>> On Tue, Nov 24, 2026 at 05:37:23PM +0000, Peter Maydell wrote:
>>> On Tue, 24 Nov 2026 at 16:36, Peter Xu <peterx@redhat.com> wrote:
>>>>
>>>> On Tue, Nov 24, 2026 at 03:52:22PM +0000, Peter Maydell wrote:
>>>>> Hi -- can I ping people on this memory subsystem question
>>>>> again, now that hopefully those at KVM Forum have been able
>>>>> to dig themselves out from any email backlog? I'm really
>>>>
>>>> Not yet for me, maybe it's because I'm slow.. :( Also because new things
>>>> keep coming too.
>>>>
>>>>> not sure what the intentions of the MR and RAMBlock APIs
>>>>> are here w.r.t. alignment...
>>>>>
>>>>> thanks
>>>>> -- PMM
>>>>>
>>>>> On Mon, 16 Nov 2026 at 15:03, Peter Maydell <peter.maydell@linaro.org> wrote:
>>>>>>
>>>>>> memory_region_init_ram_ptr() (and memory_region_init_ram_device_ptr())
>>>>>> create a MemoryRegion backed by a lump of memory provided by the caller.
>>>>>> They do this by calling qemu_ram_alloc_from_ptr(), passing the size
>>>>>> and pointer along. However, qemu_ram_alloc_from_ptr() does this,
>>>>>> regardless of whether it was given a host pointer or not:
>>>>>>
>>>>>>      align = qemu_real_host_page_size();
>>>>>>      align = MAX(align, TARGET_PAGE_SIZE);
>>>>>>      size = ROUND_UP(size, align);
>>>>>>      max_size = ROUND_UP(max_size, align);
>>>>>>
>>>>>> The result is that if the caller passed us a lump of memory that's
>>>>>> not a multiple of both the host and target page sizes then we create
>>>>>> a RAMBlock whose used_length and max_length fields claim that it's
>>>>>> larger than the actual backing memory. Any user of RAMBlocks that
>>>>>> trusts that information (such as the migration code) will then
>>>>
>>>> I don't think I fully digested everything, so I just quickly glimpsed over
>>>> the conext so far just to start replying something..
>>>>
>>>> One thing about migration: I don't think we will migrate these ramblocks,
>>>> because we need to register them via memory_region_register_ram(), and we
>>>> don't do that for ram pointer based MRs, AFAIU.
> 
> 
>>> The TPM code does as well:
>>>          vmstate_register_ram(&s->ppi.ram, dev);
>>> but because it ensures it creates the backing ram both aligned to
>>> the host page size and oversized to a multiple the host page size,
>>> the migration code works even though it is accessing something
>>> larger than the MemoryRegion itself says is valid.
>>
>> For this one, I think we need to allow user specify MR alignment for
>> APIs like memory_region_init_ram(), instead of playing trick with self
>> allocation with ram_pointer assignments.
> 
> Cc'ing Igor / Marc-André for
> https://lore.kernel.org/qemu-devel/CAJ+F1CKaRhO8sGf51SHf1mrL=RA+NmCdtLdPcpMrcufp4wfB3w@mail.gmail.com/
> https://lore.kernel.org/qemu-devel/87in3kfiic.fsf@trasno.org/
> 
>   > > > migration code is assuming RAM is multiple of TARGET_PAGE_SIZE.
>   > >
>   > > Physical RAM is multiple of TARGET_PAGE_SIZE O:-)
> 
>   > > > Should the migration code be fixed, or should the TPM code allocate
>   > > > ram differently?
>   > >
>   > > Migration people (i.e. me) would preffer that you fix the TPM
>   > > allocation.  Or you can decide that this is *not* RAM.  The unit of
>   > > transfer for migrate ram is ram pages, a.k.a. TARGET_PAGE_SIZE.
> 
>   > I have done some small adjustments to allow
>   > memory_region_init_ram_device_ptr() to work with a MemoryRegions size
>   > != backed RAMBlock, and it seems to work fine (and doesn't need to
>   > allocate more space of guest memory range, or fall back to mmio)
> 
> Cc'ing Cédric, similar issue in VFIO?
> https://lore.kernel.org/qemu-devel/CAFEAcA-QHJ=HaBc5WSLLap8NdDw+tty4EFfGt6cmmNOK6e_m7w@mail.gmail.com/

Today, vfio_region_mmap() first mmaps an oversized anonymous
reservation before calling memory_region_init_ram_device_ptr().
Those ranges are aligned and sized to host pages and immune to
any round-up I would say.

And hw/vfio/ never calls vmstate_register_ram().

As for the "whitelist", I'd like to remove vfio_known_safe_misalignment()
by using memory_region_set_skip_iommu_map() where possible. Requires
some thinking. I think the device model should say what doesn't need
IOMMU mapping, not the VFIO listener guessing. I am looking at the P2P
PCI BAR in the background too.



> 
>> Actually, I am aware of a kubevirt demand to enable 2M alignment for shmem
>> backends, which needs exactly the same thing.
> [...]


