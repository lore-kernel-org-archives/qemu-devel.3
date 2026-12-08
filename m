Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8EF606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=POeULDVs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OijVqWm5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xasCH-0006i2-4j; Tue, 08 Dec 2026 05:13:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xasCG-0006hr-3M
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:13:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xasCC-0000Ep-Rp
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:13:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796724796;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=n+NGQkjYeQH6BmcFaxaqKbyKPcvHonKACG7Md2gVn2U=;
 b=POeULDVs1p95RhlLj/+f81Ln8ePZ7qFNLCCb9kymgiKR4I4ggWvDi/wiLPlCEfNXnIVuHA
 YlOySTV1+pQVI+smkXoGeBUrsk1RegNmch3KryEm276EbQilQKFKjIt0VYjjK5p5r2Azon
 rvdAdubVpEpXlrL+LpRmKIQm7VjV0wc=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-H78yirbIMxKqjzaj86_C1g-1; Tue, 8 Dec 2026 10:13:12 +0000
X-MC-Unique: H78yirbIMxKqjzaj86_C1g-1
X-Mimecast-MFC-AGG-ID: H78yirbIMxKqjzaj86_C1g_1796724791
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-48e0ef019a4so3157104f8f.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 02:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796724791; x=1797329591; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=n+NGQkjYeQH6BmcFaxaqKbyKPcvHonKACG7Md2gVn2U=;
 b=OijVqWm5881uAShtK5PhjXp82TAxtHtEKXZRwAPNpuemrl7qOLLBq3DqGX/XwA8Ki9
 z3t969wn4Z9ZUyVrjNGcDwtv7Gpz3lzlU6una2LLH0dEig58RXO5iLTl/aVb+PeT213e
 acgR8at6yW/TQ6Nc2cmOTQwbLbVOVLEW9GTPSf+Mv2SThUpLY0pCLRV9ARRpvguXKUDj
 SP22mSYsaljdUCuO1uhM83HP5De2zfXF9zZiaKrnkwRv7GN282pkm+bMgpZIUQcHm+Hr
 bkasNzqOBSEzfWQAmz0ee4tMjODcQ3VgWpOzY08C4u5/LtE5NZzr8u7MG1Q81hL9CaYy
 UJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796724791; x=1797329591;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=n+NGQkjYeQH6BmcFaxaqKbyKPcvHonKACG7Md2gVn2U=;
 b=hsSjTSqWEEVksfHeIjvfcJVDm5086MBmvgVppxN0HNl6563pjO6bFQA0TPbZ0ypdbe
 V9rUImU+ZejMCF1UqBCYXt7GSO38lLYUfDsR/WcRHlAuiiLGTeaxcRviMkL+PsBJ5R3c
 vU0Ll5qDKJBkRK5s+vSd07WLkmAz93giClHLTSGQLC84JcVZOlyFScQssKniQxorrlYH
 vg89OfO9bFdg+vTgTPJMv7fVxBsmq/LWtT25fcBr8cm6CnQMk+o9npV4uypJoPmJMXPh
 yqjuTV8yQTKS7akFxYkfJpyvPZwU3TbiN36LSSh8NMEaWB2Ltv1mkmfh+O1rWIWpQ1aH
 wZMw==
X-Gm-Message-State: AB4q+uHeIEAC8j6xkz3b7EeYoKoV4Wp+BFE/sDxQrrHReP5ligecpZjO
 f8gcksd8fjSWNQZSRZZxBssvcWMHiMguHwxe7u430pOysONe5OOTD5k0Q1LJBqmV944JR1+rRwQ
 HLNj8xFwzZSWjFtk26L3czdn9mZpVTs65lREhvvby71ULrK6VO8+Zsh8J
X-Gm-Gg: AZFdTZf96J+k0k+koeQKXku8sXOc0YnFqZNLFqnFfya+CXQu/ZMC5sECWxfzVth5a+r
 jln0UglzVdr7oTEPmT1DAEoKC69S+lKbMguoHnESYHFPsuNAif0oyA2A4QtGupguyttM0LgCcY7
 CFFAA5X2Q3WNyD+dopIbQjWGI/iFItCqetzOmMy+YbGVMBtw3UZFeoxxnVXINzAcPLxXqrTXA+n
 OwrvxJcSblT0Mse7aXxVwB3xxj8V0CynAsdZ3cQYoPVvZxhDZoRl0c2c4MJdx0Q4WgAhjz+R2v1
 CF66Gf45pg1gz+rPrm9CrcI+Ea8165WF0DWsBrBoseW8IRR2b4yCodQDoGPjxvncjcij2lvsk7p
 tfwuK53LuNY8R/lMdPwBCRGzlVBlNgcGZs7LbvMxzh8VsO9zux+RhWWnvCkQe72imBOG4xGlqcx
 HYnEefqfBKY8Ze
X-Received: by 2002:a05:6000:4b1e:b0:492:dddc:64df with SMTP id
 ffacd0b85a97d-4d1e8cc3643mr24920505f8f.16.1796724790962; 
 Tue, 08 Dec 2026 02:13:10 -0800 (PST)
X-Received: by 2002:a05:6000:4b1e:b0:492:dddc:64df with SMTP id
 ffacd0b85a97d-4d1e8cc3643mr24920464f8f.16.1796724790515; 
 Tue, 08 Dec 2026 02:13:10 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm32291620f8f.39.2026.12.08.02.13.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 02:13:09 -0800 (PST)
Message-ID: <693180bc-3173-49fa-a001-2a956334dd4a@redhat.com>
Date: Tue, 8 Dec 2026 11:13:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [RFC] virtio-gpu + VFIO buffer sharing: dmabuf provider interface
 (was Re: [PATCH v13 6/9] vfio/device: Add support for creating dmabuf from
 multiple ranges)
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
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <6d561853-afaa-42b6-a753-397ffc16fee5@rsg.ci.i.u-tokyo.ac.jp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+ Marc-André

On 12/7/26 09:27, Akihiko Odaki wrote:
> On 2026/12/05 20:49, Cédric Le Goater wrote:
>> On 12/5/26 00:06, Kasireddy, Vivek wrote:
>>> Hi Akihiko,
>>>
>>>>> Thank you for the guidance. Rephrasing your points:
>>>>>
>>>>> - Negative errno is often convenient, but an alternative set of error
>>>>>     codes are used when it's a bad fit.
>>>>>
>>>>> - KISS: encode specific error conditions to be distinguished instead
>>>> encoding all.
>>>>>
>>>>> This brings us to a common architectural intersection: How should a
>>>> function handle and propagate errors when its callees return
>>>> overlapping -errno values that require different treatment by the caller?
>>> Not sure whether you got a chance to look into the latest response from
>>> Cedric (on 10/14) but I am still wondering how to break through this gridlock.
>>> Please let us know your thoughts and a provide a path forward for fixing
>>> this issue.
>>
>>
>> One extra issue, adding complexity, is deciding whether a buffer can
>> be exported through the VFIO backend and creating the dmabuf. These
>> are two distinct questions. I introduced a new helper for it :
>> vfio_device_iov_resolve().
>>
>> vfio_device_create_dmabuf_fd() and vfio_device_mmap_dmabuf() can now
>> take a VFIODevice, which is consistent with the interface. Reworked
>> routine virtio_gpu_init_dmabuf() with it and added some aborts.
>>
>> Please look at this tree and its last commit  :
>>
>>    https://github.com/legoater/qemu/tree/virtio-gpu-dmabuf
>>
>> The VFIO code is below.
> 
> On 2026/12/05 20:49, Cédric Le Goater wrote:
>  > One extra issue, adding complexity, is deciding whether a buffer can
>  > be exported through the VFIO backend and creating the dmabuf. These
>  > are two distinct questions. I introduced a new helper for it :
>  > vfio_device_iov_resolve().
> 
> Thanks for the proposal, and sorry for the delayed response.
> 
> Separating the two operations indeed addresses my concern about overlapping errno values. I'm fine with using negative errno for vfio_device_create_dmabuf_fd() with this interface.
> 
> However, as discussed in April [1], one of the reasons we ended up with the current interface was to avoid exposing VFIO internals to virtio-gpu. Your proposal keeps the actual lookup implementation in VFIO, which addresses that concern to some extent, but now the caller needs to orchestrate the lookups and subsequent operations.
> 
> In particular, we perform essentially the same lookups three times and rely on the assumption that the subsequent lookups cannot fail.
> 
>  >     /*
>  >      * The buffer is expected to have been resolved with by the caller
>  >      * vfio_device_iov_resolve(). The lookups below cannot fail, so
>  >      * use &error_abort.
>  >      */
> 
> What guarantees that the subsequent lookups cannot fail? If we rely on particular synchronization or lifetime guarantees, we should document them as part of the API contract.

The three calls run together in one command handler, same thread,
BQL held, same iov. Nothing can change in between. If a lookup
fails, the code is broken. Yes, we can document this.


> If we separate resolution from creation, perhaps it makes more sense to retain the resolution results in an opaque object and have the creation and mmap helpers consume it. This would also avoid exposing VFIODevice to the caller and repeating the lookups.

Yes, the same work is done three times. That is because each call
has to find the VFIO device again by itself. An opaque handle
fixes that.
  
> That said, I'm not sure introducing another object and its lifetime management is justified just to distinguish two error conditions.
  
I think the repeated lookup messiness is a symptom of something larger.

Backing virtio-gpu blob resources with VFIO device memory connects a
virtio-gpu device to a host VFIO device, but nothing in QEMU
represents that relation: no object for "this virtio-gpu instance may
share buffers with that VFIO device".

The association is instead inferred from the host address space:

   iov_base -> qemu_ram_block_from_host()
            -> rb->mr
	   -> mr->container
            -> mr->ops == &vfio_region_ops ?
	   -> mr->opaque
	   -> VFIODevice

The backend is selected by a udmabuf -EINVAL failure, and the VFIO
device by address matching rather than configuration.

The gap shows on the command line:

   qemu-system-x86_64 \
     -machine q35,accel=kvm -m 4G -smp 4 \
     -object iommufd,id=iommufd0 \
     -device vfio-pci,host=0000:01:00.0,iommufd=iommufd0,id=gpu0 \
     -device virtio-gpu-pci,blob=on \
     -display gtk

id=gpu0 is referenced by nothing, and management has nothing to model,
validate or restrict. Worse: the guest decides what gets exported,
guest RAM, or the device's real memory. With two assigned devices,
QEMU can export the wrong one. This is a weak design and we can do
better.


Here is a proposal to validate the provided buffer :

   -device vfio-pci,host=0000:01:00.0,iommufd=iommufd0,id=gpu0 \
   -device virtio-gpu-pci,blob=on,dmabuf-provider=gpu0

Similar to iommufd=iommufd0. QOM manages lifetime, multi-device is not
ambiguous. This would require a new TYPE_DMABUF_PROVIDER QOM interface
and its implementation in the vfio-pci model.

The "dmabuf-provider=" link is the part I'd like comments on
first. (true buffer provenance would require a virtio protocol
extension; the device-level link is what QEMU can do today).

virtio_gpu_init_dmabuf() would look something like :

     /* device attribute, set by the dmabuf-provider= link property */
     DmabufProvider *provider = g->dmabuf_provider;

     if (provider) {
         DmabufProviderClass *dpc = DMABUF_PROVIDER_GET_CLASS(provider);

         if (!dpc->owns(provider, res->iov, res->iov_cnt)) {
             qemu_log_mask(LOG_GUEST_ERROR,
                           "Cannot create dmabuf: incompatible memory\n");
             return false;
         }

         res->dmabuf_fd = dpc->export(provider, res->iov, res->iov_cnt,
                                      &local_err);
         if (res->dmabuf_fd >= 0) {
             pdata = pc->map(provider, res->iov, res->iov_cnt, &local_err);
             if (!pdata) {
                 virtio_gpu_fini_dmabuf(res);
             }
         }
     } else {
         res->dmabuf_fd = virtio_gpu_create_udmabuf(res, &local_err);
         if (res->dmabuf_fd >= 0) {
             pdata = virtio_gpu_remap_dmabuf(res, &local_err);
             if (!pdata) {
                 virtio_gpu_fini_dmabuf(res);
             }
         }
     }

With a link, blob resources come from the provider: buffers it does
not own are rejected.

Thanks,

C.



