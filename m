Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DA1606A680
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FmzdgVjD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qksBnKYM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbbD4-0004Xh-Iw; Thu, 10 Dec 2026 05:17:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xbbD2-0004XQ-T6
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 05:17:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xbbD0-0004ga-Ak
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 05:17:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796897826;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=6goJFPRgGRl3JviX3OWoJGz/W57D4mNDITplkF7YCP4=;
 b=FmzdgVjDuFul7FJeDnRAFC+evoZmDd3nvU6i5aZYiN9VvMoiGRdhuB9qyFVva0BRThGkow
 fXNDUDTHsnPKFwHiLoLi3daWomFc/8+IERj6g54N6SubdMbg3ziwCeIMk93T59XDzpk6cS
 +DlH/8uGUavJXGIRSgYPymaTWkvlS20=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-544-8MoO9kdEPFOhP7NHI-VTog-1; Thu, 10 Dec 2026 10:17:02 +0000
X-MC-Unique: 8MoO9kdEPFOhP7NHI-VTog-1
X-Mimecast-MFC-AGG-ID: 8MoO9kdEPFOhP7NHI-VTog_1796897821
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4903fc8537aso1196905f8f.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 02:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796897821; x=1797502621; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6goJFPRgGRl3JviX3OWoJGz/W57D4mNDITplkF7YCP4=;
 b=qksBnKYMvkyuakdIG1F4/dH0byb/+29iEa8Rqc4YGlQ7ubw/Bpj/rk5o8W9eHr81jZ
 WLT4MEUkL+y0v8Hv26OqaXc2dAqS2TVadfMzMMBkJ1HeOrb4eBDkIXzb5CETpHoMlamA
 kq+zRe3EKG5jbtYjRvVHO1qAPRHEjYqJqPlQyFXkmhQifUSh2gN8zbU+zjeukrRSiXsw
 VGh2fMMHrlRdrC95KCn+jX3ochp978mOyVUG/VfhBpgIs0gfgmM9uOcG+f6bNj1hXuG7
 3hO9oMywgBZsNy6Aq0dLTSj1hY68NPZBHu28NEzXpTQq3RZuGlv1tYUoa2XIN2o6ekvh
 ubpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897821; x=1797502621;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6goJFPRgGRl3JviX3OWoJGz/W57D4mNDITplkF7YCP4=;
 b=l6rNHb9KUAnAZL4VqPgOlQHXogrCwg4ZZZWvsKNrJ87zd56L5Me6ip4hUauAKkZHUH
 UomAzQK0AlRaTUs5uLOBGdPPb/uI/ADKdkT4xr4HF1EeLftOZlzv73CNToH3AuDT7vXx
 n6wYgWVyuYXULsUjyxcnphmfsvN6JBBpowl6JbKMlVJz/D2v86xTIeDfja8D5Ha2kTaF
 tF+KObJx46Dbn5yad7k9sLlNKlzz3Pp4VfD08yZcMNkoHkGZ2EKOkJ1yBfbYiJ/eFE4t
 44oA8PVh+cfQ8b6/CiuPb4DbwKD4pJkvwVJZ4Yt+UtQZBuN8zIv7PenimPs7tjJD9jiA
 gSqw==
X-Gm-Message-State: AB4q+uGCCVCbyWBG1PomdUxLZFZ4hqaR7ju8dXJNdf9vpq2nlPGPAR0U
 SLFrs1LQm/narrVj9ZdnD6qAxFeqdFBwL0UJLvKCMAIxakYROM+miIK1odM/nD/VMPfHQ0tkP+d
 2vgA7B0MldUfbxoMdLCb1Zf7ROKQFjUKZFHWlSKqLIQ+GflJ4bm6ah6RZ
X-Gm-Gg: AZFdTZe+oxjne2GtoyI6m7TydmlPk5KP3DaQ9kZLkxOiDECKFuNGJctBg616GgC9N1G
 fe3xmPopJ4HJydIEOpKBcRjOQXEhAIm7btcSrfouB2pqsdmBduyUpEUMejrXonRMT19/rZLQTt8
 4nySmj0KedmNkGuM4d274JV7z5D+JEONUyMO1avSK2IFn2FmwdsbEfBuetXEPghlSk1bXx2ay4c
 qgQCb42D3pcgdNU/C6u0UzX4KlicxhGW7HnXs4RBxfjJUPX96fuxrzNQ2zV33EWjxqFuhGZVNjw
 dJFj4MdaqJTf9dLWKoUFPEqAAccAWV77vIJDjoU8Upi0COdYF2jB1lBuAPbBnp4CfBMsTR/Wql9
 wiwp8tjQZfPHI8zCmPcMKKDM3JQ0D1X6gNMFJ34coqSbbmdYqsJrp+1UoxxhN71DROY9+6r7/SG
 rR0+9Oe0HLi9b6hw==
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id
 ffacd0b85a97d-4e079db2366mr9744536f8f.37.1796897820608; 
 Thu, 10 Dec 2026 02:17:00 -0800 (PST)
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id
 ffacd0b85a97d-4e079db2366mr9744488f8f.37.1796897820011; 
 Thu, 10 Dec 2026 02:17:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e167dce64dsm6886297f8f.15.2026.12.10.02.16.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 02:16:59 -0800 (PST)
Message-ID: <23d8da74-24db-4b9d-9d57-1c085cce06e9@redhat.com>
Date: Thu, 10 Dec 2026 11:16:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] virtio-gpu + VFIO buffer sharing: dmabuf provider interface
 (was Re: [PATCH v13 6/9] vfio/device: Add support for creating dmabuf
 from multiple ranges)
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 "Kasireddy, Vivek" <vivek.kasireddy@intel.com>,
 Markus Armbruster <armbru@redhat.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 Alex Williamson <alex@shazbot.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261007201222.648687-1-vivek.kasireddy@intel.com>
 <20261007201222.648687-7-vivek.kasireddy@intel.com>
 <306e36da-31eb-4e54-8b47-afb5ae55a6c9@redhat.com>
 <IA0PR11MB7185A1C516474E6EA317F8E9F89F2@IA0PR11MB7185.namprd11.prod.outlook.com>
 <98667ef2-8931-497a-bb76-04097a2aa43b@rsg.ci.i.u-tokyo.ac.jp>
 <CH3PR11MB71774290FE2CE0532AD32FADF89E2@CH3PR11MB7177.namprd11.prod.outlook.com>
 <c18f2fde-5dae-45c5-a61a-8cade3ae5286@redhat.com>
 <87h5ioepb9.fsf@pond.sub.org>
 <3f38296f-012f-40af-807d-5979e4759015@rsg.ci.i.u-tokyo.ac.jp>
 <8fabff75-f7d7-40a0-bd8d-acef46b76530@redhat.com>
 <IA0PR11MB7185FCC607537ACCF4376814F84A2@IA0PR11MB7185.namprd11.prod.outlook.com>
 <50142ba2-3f04-439a-8af5-712751222b9e@redhat.com>
 <6d561853-afaa-42b6-a753-397ffc16fee5@rsg.ci.i.u-tokyo.ac.jp>
 <693180bc-3173-49fa-a001-2a956334dd4a@redhat.com>
 <43a8a625-281b-4438-8d0e-521e7070fc9c@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <43a8a625-281b-4438-8d0e-521e7070fc9c@rsg.ci.i.u-tokyo.ac.jp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On 12/10/26 10:22, Akihiko Odaki wrote:
> On 2026/12/08 19:13, Cédric Le Goater wrote:
>> + Marc-André
>>
>> On 12/7/26 09:27, Akihiko Odaki wrote:
>>> On 2026/12/05 20:49, Cédric Le Goater wrote:
>>>> On 12/5/26 00:06, Kasireddy, Vivek wrote:
>>>>> Hi Akihiko,
>>>>>
>>>>>>> Thank you for the guidance. Rephrasing your points:
>>>>>>>
>>>>>>> - Negative errno is often convenient, but an alternative set of error
>>>>>>>     codes are used when it's a bad fit.
>>>>>>>
>>>>>>> - KISS: encode specific error conditions to be distinguished instead
>>>>>> encoding all.
>>>>>>>
>>>>>>> This brings us to a common architectural intersection: How should a
>>>>>> function handle and propagate errors when its callees return
>>>>>> overlapping -errno values that require different treatment by the caller?
>>>>> Not sure whether you got a chance to look into the latest response from
>>>>> Cedric (on 10/14) but I am still wondering how to break through this gridlock.
>>>>> Please let us know your thoughts and a provide a path forward for fixing
>>>>> this issue.
>>>>
>>>>
>>>> One extra issue, adding complexity, is deciding whether a buffer can
>>>> be exported through the VFIO backend and creating the dmabuf. These
>>>> are two distinct questions. I introduced a new helper for it :
>>>> vfio_device_iov_resolve().
>>>>
>>>> vfio_device_create_dmabuf_fd() and vfio_device_mmap_dmabuf() can now
>>>> take a VFIODevice, which is consistent with the interface. Reworked
>>>> routine virtio_gpu_init_dmabuf() with it and added some aborts.
>>>>
>>>> Please look at this tree and its last commit  :
>>>>
>>>>    https://github.com/legoater/qemu/tree/virtio-gpu-dmabuf
>>>>
>>>> The VFIO code is below.
>>>
>>> On 2026/12/05 20:49, Cédric Le Goater wrote:
>>>  > One extra issue, adding complexity, is deciding whether a buffer can
>>>  > be exported through the VFIO backend and creating the dmabuf. These
>>>  > are two distinct questions. I introduced a new helper for it :
>>>  > vfio_device_iov_resolve().
>>>
>>> Thanks for the proposal, and sorry for the delayed response.
>>>
>>> Separating the two operations indeed addresses my concern about overlapping errno values. I'm fine with using negative errno for vfio_device_create_dmabuf_fd() with this interface.
>>>
>>> However, as discussed in April [1], one of the reasons we ended up with the current interface was to avoid exposing VFIO internals to virtio-gpu. Your proposal keeps the actual lookup implementation in VFIO, which addresses that concern to some extent, but now the caller needs to orchestrate the lookups and subsequent operations.
>>>
>>> In particular, we perform essentially the same lookups three times and rely on the assumption that the subsequent lookups cannot fail.
>>>
>>>  >     /*
>>>  >      * The buffer is expected to have been resolved with by the caller
>>>  >      * vfio_device_iov_resolve(). The lookups below cannot fail, so
>>>  >      * use &error_abort.
>>>  >      */
>>>
>>> What guarantees that the subsequent lookups cannot fail? If we rely on particular synchronization or lifetime guarantees, we should document them as part of the API contract.
>>
>> The three calls run together in one command handler, same thread,
>> BQL held, same iov. Nothing can change in between. If a lookup
>> fails, the code is broken. Yes, we can document this.
> 
> Thanks for the clarification. Please note, however, that this complexity is not present in Vivek's latest patch series. The lookup failures are handled locally in VFIO without imposing an additional precondition on the caller or introducing abort paths. This complexity arises from our attempt to avoid the custom error enum.
> 
>>
>>
>>> If we separate resolution from creation, perhaps it makes more sense to retain the resolution results in an opaque object and have the creation and mmap helpers consume it. This would also avoid exposing VFIODevice to the caller and repeating the lookups.
>>
>> Yes, the same work is done three times. That is because each call
>> has to find the VFIO device again by itself. An opaque handle
>> fixes that.
>>
>>> That said, I'm not sure introducing another object and its lifetime management is justified just to distinguish two error conditions.
>>
>> I think the repeated lookup messiness is a symptom of something larger.
>>
>> Backing virtio-gpu blob resources with VFIO device memory connects a
>> virtio-gpu device to a host VFIO device, but nothing in QEMU
>> represents that relation: no object for "this virtio-gpu instance may
>> share buffers with that VFIO device".
>>
>> The association is instead inferred from the host address space:
>>
>>    iov_base -> qemu_ram_block_from_host()
>>             -> rb->mr
>>         -> mr->container
>>             -> mr->ops == &vfio_region_ops ?
>>         -> mr->opaque
>>         -> VFIODevice
>>
>> The backend is selected by a udmabuf -EINVAL failure, and the VFIO
>> device by address matching rather than configuration.
>>
>> The gap shows on the command line:
>>
>>    qemu-system-x86_64 \
>>      -machine q35,accel=kvm -m 4G -smp 4 \
>>      -object iommufd,id=iommufd0 \
>>      -device vfio-pci,host=0000:01:00.0,iommufd=iommufd0,id=gpu0 \
>>      -device virtio-gpu-pci,blob=on \
>>      -display gtk
>>
>> id=gpu0 is referenced by nothing, and management has nothing to model,
>> validate or restrict. Worse: the guest decides what gets exported,
>> guest RAM, or the device's real memory. With two assigned devices,
>> QEMU can export the wrong one. This is a weak design and we can do
>> better.
>>
>>
>> Here is a proposal to validate the provided buffer :
>>
>>    -device vfio-pci,host=0000:01:00.0,iommufd=iommufd0,id=gpu0 \
>>    -device virtio-gpu-pci,blob=on,dmabuf-provider=gpu0
>>
>> Similar to iommufd=iommufd0. QOM manages lifetime, multi-device is not
>> ambiguous. This would require a new TYPE_DMABUF_PROVIDER QOM interface
>> and its implementation in the vfio-pci model.
>>
>> The "dmabuf-provider=" link is the part I'd like comments on
>> first. (true buffer provenance would require a virtio protocol
>> extension; the device-level link is what QEMU can do today).
>>
>> virtio_gpu_init_dmabuf() would look something like :
>>
>>      /* device attribute, set by the dmabuf-provider= link property */
>>      DmabufProvider *provider = g->dmabuf_provider;
>>
>>      if (provider) {
>>          DmabufProviderClass *dpc = DMABUF_PROVIDER_GET_CLASS(provider);
>>
>>          if (!dpc->owns(provider, res->iov, res->iov_cnt)) {
>>              qemu_log_mask(LOG_GUEST_ERROR,
>>                            "Cannot create dmabuf: incompatible memory\n");
>>              return false;
>>          }
>>
>>          res->dmabuf_fd = dpc->export(provider, res->iov, res->iov_cnt,
>>                                       &local_err);
>>          if (res->dmabuf_fd >= 0) {
>>              pdata = pc->map(provider, res->iov, res->iov_cnt, &local_err);
>>              if (!pdata) {
>>                  virtio_gpu_fini_dmabuf(res);
>>              }
>>          }
>>      } else {
>>          res->dmabuf_fd = virtio_gpu_create_udmabuf(res, &local_err);
>>          if (res->dmabuf_fd >= 0) {
>>              pdata = virtio_gpu_remap_dmabuf(res, &local_err);
>>              if (!pdata) {
>>                  virtio_gpu_fini_dmabuf(res);
>>              }
>>          }
>>      }
>>
>> With a link, blob resources come from the provider: buffers it does
>> not own are rejected.
> 
> I think there is a discrepancy between this assumption and the intended use case of Vivek's series.
> 
> Both the QEMU patch series and the associated kernel patch series [1] are designed to allow a single virtio-gpu device to handle resources backed by either system RAM or VFIO device memory. The backing memory is specified on a per-resource basis, not on a per-device basis.
> 
> Moreover, the Linux virtio-gpu driver creates guest blob resources for ordinary dumb buffers in virtio_gpu_mode_dumb_create(), independently of the DMA-BUF import functionality.
> 
> The proposed implementation would reject such resources when a VFIO provider is configured. We would therefore still need to support the udmabuf path regardless of whether a VFIO provider is configured, and the selection of the DMA-BUF exporter would remain a per-resource operation.
> 
> [1] https://lore.kernel.org/dri-devel/20241126031643.3490496-1-vivek.kasireddy@intel.com/
> 
> Regards,
> Akihiko Odaki


I don't know virtio-gpu internals well enough to argue the per-resource
details here. What I do see is that the current design interconnects
two devices with fuzzy logic.

None of the VIRTIO_GPU_BLOB_MEM_* values seem to play a role in the
dmabuf path: backends are picked by errnos and devices by addresses.
That relation should be explicit, not inferred. The link property is
one way.

Thanks,

C.


