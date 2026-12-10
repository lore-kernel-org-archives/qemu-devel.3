Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAFC606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=fYboKEQv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbaM2-00031b-HN; Thu, 10 Dec 2026 04:22:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xbaLz-00031R-GU
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:22:19 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xbaLv-00019z-Fx
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:22:18 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BA9M4rn018069
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Thu, 10 Dec 2026 18:22:04 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=UOM8PFHNzSuMEqc668B9E9YOmRu8HOuka9hPyoTfIdw=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796894524; v=1;
 b=fYboKEQv1PaAqWDGlxggOzX2E/qqHwqqvzgGJHkFKJh6KqnyK+IckOXD+uamCo3e
 Bbya8pS4gvMqFvy8aHK9R8kHSoQw/xS72rHnPTgv/yNm4OSaOdDs2yN/HUg2rCXv
 3/ZKGnLd9Vf9BCcSdVcBo6WTC+wDPRxQUauJ+ULtINDFm4VoA1Ezz14467ORHhJO
 UBUV/+duI29uL8uaVAnhokEf8klyljQvQL7LGW1FteGxxcgiOr17ahiOGq7B59Ct
 27xGbZiJtAwxxJXVnrRHXRuZhPIZc7rCNc4wJ0NVvnVdOZUwY325bSbfh05zua6t
 PszPiR+Ch5BleDFFpAd0pA==
Message-ID: <43a8a625-281b-4438-8d0e-521e7070fc9c@rsg.ci.i.u-tokyo.ac.jp>
Date: Thu, 10 Dec 2026 18:22:03 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] virtio-gpu + VFIO buffer sharing: dmabuf provider interface
 (was Re: [PATCH v13 6/9] vfio/device: Add support for creating dmabuf
 from multiple ranges)
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>,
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
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <693180bc-3173-49fa-a001-2a956334dd4a@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=49.212.243.89;
 envelope-from=odaki@rsg.ci.i.u-tokyo.ac.jp; helo=www3579.sakura.ne.jp
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/08 19:13, Cédric Le Goater wrote:
> + Marc-André
> 
> On 12/7/26 09:27, Akihiko Odaki wrote:
>> On 2026/12/05 20:49, Cédric Le Goater wrote:
>>> On 12/5/26 00:06, Kasireddy, Vivek wrote:
>>>> Hi Akihiko,
>>>>
>>>>>> Thank you for the guidance. Rephrasing your points:
>>>>>>
>>>>>> - Negative errno is often convenient, but an alternative set of error
>>>>>>     codes are used when it's a bad fit.
>>>>>>
>>>>>> - KISS: encode specific error conditions to be distinguished instead
>>>>> encoding all.
>>>>>>
>>>>>> This brings us to a common architectural intersection: How should a
>>>>> function handle and propagate errors when its callees return
>>>>> overlapping -errno values that require different treatment by the 
>>>>> caller?
>>>> Not sure whether you got a chance to look into the latest response from
>>>> Cedric (on 10/14) but I am still wondering how to break through this 
>>>> gridlock.
>>>> Please let us know your thoughts and a provide a path forward for 
>>>> fixing
>>>> this issue.
>>>
>>>
>>> One extra issue, adding complexity, is deciding whether a buffer can
>>> be exported through the VFIO backend and creating the dmabuf. These
>>> are two distinct questions. I introduced a new helper for it :
>>> vfio_device_iov_resolve().
>>>
>>> vfio_device_create_dmabuf_fd() and vfio_device_mmap_dmabuf() can now
>>> take a VFIODevice, which is consistent with the interface. Reworked
>>> routine virtio_gpu_init_dmabuf() with it and added some aborts.
>>>
>>> Please look at this tree and its last commit  :
>>>
>>>    https://github.com/legoater/qemu/tree/virtio-gpu-dmabuf
>>>
>>> The VFIO code is below.
>>
>> On 2026/12/05 20:49, Cédric Le Goater wrote:
>>  > One extra issue, adding complexity, is deciding whether a buffer can
>>  > be exported through the VFIO backend and creating the dmabuf. These
>>  > are two distinct questions. I introduced a new helper for it :
>>  > vfio_device_iov_resolve().
>>
>> Thanks for the proposal, and sorry for the delayed response.
>>
>> Separating the two operations indeed addresses my concern about 
>> overlapping errno values. I'm fine with using negative errno for 
>> vfio_device_create_dmabuf_fd() with this interface.
>>
>> However, as discussed in April [1], one of the reasons we ended up 
>> with the current interface was to avoid exposing VFIO internals to 
>> virtio-gpu. Your proposal keeps the actual lookup implementation in 
>> VFIO, which addresses that concern to some extent, but now the caller 
>> needs to orchestrate the lookups and subsequent operations.
>>
>> In particular, we perform essentially the same lookups three times and 
>> rely on the assumption that the subsequent lookups cannot fail.
>>
>>  >     /*
>>  >      * The buffer is expected to have been resolved with by the caller
>>  >      * vfio_device_iov_resolve(). The lookups below cannot fail, so
>>  >      * use &error_abort.
>>  >      */
>>
>> What guarantees that the subsequent lookups cannot fail? If we rely on 
>> particular synchronization or lifetime guarantees, we should document 
>> them as part of the API contract.
> 
> The three calls run together in one command handler, same thread,
> BQL held, same iov. Nothing can change in between. If a lookup
> fails, the code is broken. Yes, we can document this.

Thanks for the clarification. Please note, however, that this complexity 
is not present in Vivek's latest patch series. The lookup failures are 
handled locally in VFIO without imposing an additional precondition on 
the caller or introducing abort paths. This complexity arises from our 
attempt to avoid the custom error enum.

> 
> 
>> If we separate resolution from creation, perhaps it makes more sense 
>> to retain the resolution results in an opaque object and have the 
>> creation and mmap helpers consume it. This would also avoid exposing 
>> VFIODevice to the caller and repeating the lookups.
> 
> Yes, the same work is done three times. That is because each call
> has to find the VFIO device again by itself. An opaque handle
> fixes that.
> 
>> That said, I'm not sure introducing another object and its lifetime 
>> management is justified just to distinguish two error conditions.
> 
> I think the repeated lookup messiness is a symptom of something larger.
> 
> Backing virtio-gpu blob resources with VFIO device memory connects a
> virtio-gpu device to a host VFIO device, but nothing in QEMU
> represents that relation: no object for "this virtio-gpu instance may
> share buffers with that VFIO device".
> 
> The association is instead inferred from the host address space:
> 
>    iov_base -> qemu_ram_block_from_host()
>             -> rb->mr
>         -> mr->container
>             -> mr->ops == &vfio_region_ops ?
>         -> mr->opaque
>         -> VFIODevice
> 
> The backend is selected by a udmabuf -EINVAL failure, and the VFIO
> device by address matching rather than configuration.
> 
> The gap shows on the command line:
> 
>    qemu-system-x86_64 \
>      -machine q35,accel=kvm -m 4G -smp 4 \
>      -object iommufd,id=iommufd0 \
>      -device vfio-pci,host=0000:01:00.0,iommufd=iommufd0,id=gpu0 \
>      -device virtio-gpu-pci,blob=on \
>      -display gtk
> 
> id=gpu0 is referenced by nothing, and management has nothing to model,
> validate or restrict. Worse: the guest decides what gets exported,
> guest RAM, or the device's real memory. With two assigned devices,
> QEMU can export the wrong one. This is a weak design and we can do
> better.
> 
> 
> Here is a proposal to validate the provided buffer :
> 
>    -device vfio-pci,host=0000:01:00.0,iommufd=iommufd0,id=gpu0 \
>    -device virtio-gpu-pci,blob=on,dmabuf-provider=gpu0
> 
> Similar to iommufd=iommufd0. QOM manages lifetime, multi-device is not
> ambiguous. This would require a new TYPE_DMABUF_PROVIDER QOM interface
> and its implementation in the vfio-pci model.
> 
> The "dmabuf-provider=" link is the part I'd like comments on
> first. (true buffer provenance would require a virtio protocol
> extension; the device-level link is what QEMU can do today).
> 
> virtio_gpu_init_dmabuf() would look something like :
> 
>      /* device attribute, set by the dmabuf-provider= link property */
>      DmabufProvider *provider = g->dmabuf_provider;
> 
>      if (provider) {
>          DmabufProviderClass *dpc = DMABUF_PROVIDER_GET_CLASS(provider);
> 
>          if (!dpc->owns(provider, res->iov, res->iov_cnt)) {
>              qemu_log_mask(LOG_GUEST_ERROR,
>                            "Cannot create dmabuf: incompatible memory\n");
>              return false;
>          }
> 
>          res->dmabuf_fd = dpc->export(provider, res->iov, res->iov_cnt,
>                                       &local_err);
>          if (res->dmabuf_fd >= 0) {
>              pdata = pc->map(provider, res->iov, res->iov_cnt, &local_err);
>              if (!pdata) {
>                  virtio_gpu_fini_dmabuf(res);
>              }
>          }
>      } else {
>          res->dmabuf_fd = virtio_gpu_create_udmabuf(res, &local_err);
>          if (res->dmabuf_fd >= 0) {
>              pdata = virtio_gpu_remap_dmabuf(res, &local_err);
>              if (!pdata) {
>                  virtio_gpu_fini_dmabuf(res);
>              }
>          }
>      }
> 
> With a link, blob resources come from the provider: buffers it does
> not own are rejected.

I think there is a discrepancy between this assumption and the intended 
use case of Vivek's series.

Both the QEMU patch series and the associated kernel patch series [1] 
are designed to allow a single virtio-gpu device to handle resources 
backed by either system RAM or VFIO device memory. The backing memory is 
specified on a per-resource basis, not on a per-device basis.

Moreover, the Linux virtio-gpu driver creates guest blob resources for 
ordinary dumb buffers in virtio_gpu_mode_dumb_create(), independently of 
the DMA-BUF import functionality.

The proposed implementation would reject such resources when a VFIO 
provider is configured. We would therefore still need to support the 
udmabuf path regardless of whether a VFIO provider is configured, and 
the selection of the DMA-BUF exporter would remain a per-resource operation.

[1] 
https://lore.kernel.org/dri-devel/20241126031643.3490496-1-vivek.kasireddy@intel.com/

Regards,
Akihiko Odaki

