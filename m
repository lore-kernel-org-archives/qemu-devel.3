Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5982D606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MzPYjmHu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaADu-0003ds-7q; Sun, 06 Dec 2026 06:16:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xaADt-0003dZ-0e
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 06:16:05 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xaADr-0001rO-5B
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 06:16:04 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so2075589f8f.2
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 03:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796555761; x=1797160561; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=P1d50TkXwvPl//0bvZN4KChzrKSYmUI1uZ+7dpwzb6E=;
 b=MzPYjmHudcA+mK9/g6dkF1y0wQL+tbwQ8aDV8zumk+RL/x8r0yxpzcS9WFeRW77ZKg
 ajdUwD6oC3HdsmfDWyuZX/YON3+AA+Eo1VxQ21eGKzM5TyTu0bi7V0mDgXDZCiVb/PYu
 jsk+zTj3Lfxx+YhHLcM0u90BdQbxC2fXsK2qQjP7j1DpP0Zm6fhy+dkXlRnLca5d09wO
 vk/bEjOMLhOs+PkRulEYSe/qtD3GkSGXtJ+p5KTngwESiaQgykPICoD7dPjgo2UrjfYf
 WyQFKkmm2IgDx75X8p47O3pCMEaVdLK5ZEC/s1uN4wcAKj8cCEmYY44QgT5vX/Oawmin
 wqIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796555761; x=1797160561;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=P1d50TkXwvPl//0bvZN4KChzrKSYmUI1uZ+7dpwzb6E=;
 b=BHwZSSqNYGBAbegApD9H+Z61BSkcWVkXpMgn6gtMUD6QGi/v8Wic6GIj93v95J6dS/
 AbDrIWJ66W0Cg/DkiTeUCSA/eLFX7upEXqodCklygGKVA5xhwSuRvIScJ7pF5vMWNTwv
 fqRlXQg/xiHFqqQvaaQPFsB5S4MQPrCetal/z8hT9NaU89HxAuYF/l5fccTkHvODAHpG
 9OSakvmAvaFkp5vUy9/zLWM4GaBda664ESrzQE4bwt0M84b2hqBipigYVxqZa+eWs/i0
 k5sSpToS4pLRUFnRwEoWy7jhOAYKnEUNG+bOo9J5lVWoVJ0fpnzqcrc3mR1NlsA4Aake
 H2xg==
X-Forwarded-Encrypted: i=1;
 AL+hErG8mNZaFeTygEz/Kq/IkfDOH4O5nEjyJLcQyA87Zinh3npdZrsBYWY2hBKenz2qC7UIECpoj/TEiKQt@nongnu.org
X-Gm-Message-State: AB4q+uGl2yGzeKfGNI56HCQJzBljas6TPTrZy++jA2PXoNBfSr0r6qSZ
 HuypNyJ8Hg/bac9OAJHGvQHPC0XePeceU5B+Z9Ta4dub+vewMSxG7s/jOjCNEW7Qock=
X-Gm-Gg: AZFdTZfXVVGo5a5L7H1CHbVMWlDyFucFmPGVCoNdVBVqAsqcESTqSLbOCDxFLUgpMiN
 qmvRKhRI+elm7+eXxu2i8coyfyhLcO+Zm6gdxI1WUVmGrxUI93TRgDk2XjR+AI38mGCqEqRqg50
 whwpphS/ayzlH/wFpQGQN+Pw+KyR1foi4/YdCXwLdAIbB33PgIhrTzNy76yCPQ+2t6Eb1qgkHHw
 tVoFq72TZ/QWVSFDCbZgb9gPtry9C9EbaNHWhFsiIV7IPyLRwcVRpSZ+x18B01Or2jQya5Cb4DQ
 yqUy6T50I1w5w1r/gFLaGXualRmTRHTxIjZ8UlbVqdIL365J9+RvWv6qHeKofO5rBdDLdF/nzsp
 srWhyiXQrS9dIybsEgWufgc66woWcYxR4/MSqRK3cPiWaaxEAiR2hF1st+Rjr9JRLEYUwScLhAR
 KWT7AiQDzBdoNdaZdu9S8K0dwbr1xgixkS1EsIrORB4O+OhJDExNzHVkO1IupDH/u0CwxiKFSFv
 d5jGxaxDMYJLvMJUyZVTdQzNbP+zxmHrRstj81cPGl4GqS9WLU5upxl3WW/l3OnmT3zFFJ18j3L
 G6/Wiy06lyQijlNedC4fSiI3NJhv
X-Received: by 2002:a05:6000:2c13:b0:4aa:812f:4cc6 with SMTP id
 ffacd0b85a97d-4d1e92857b6mr13656035f8f.22.1796555760564; 
 Sun, 06 Dec 2026 03:16:00 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm17979742f8f.41.2026.12.06.03.15.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 03:15:58 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id ADCB15F834;
 Sun, 06 Dec 2026 11:15:57 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: "Huang, Honglei" <honghuan@amd.com>
Cc: dmitry.osipenko@collabora.com,  odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com,  mst@redhat.com,  cohuck@redhat.com,
 pbonzini@redhat.com,  qemu-devel@nongnu.org
Subject: Re: [RFC PATCH v8 3/5] virtio-gpu: remove the artificial IOV
 mapping limit
In-Reply-To: <84c11e09-3926-4b93-9533-cb83439374d7@amd.com> (Honglei Huang's
 message of "Sun, 6 Dec 2026 16:38:00 +0800")
References: <20261203014352.1792475-1-honghuan@amd.com>
 <20261203014352.1792475-4-honghuan@amd.com>
 <87o6b1xl8i.fsf@draig.linaro.org>
 <84c11e09-3926-4b93-9533-cb83439374d7@amd.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Sun, 06 Dec 2026 11:15:57 +0000
Message-ID: <8733sar76a.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x433.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Huang, Honglei" <honghuan@amd.com> writes:

> On 12/4/2026 8:51 PM, Alex Benn=C3=A9e wrote:
>> Honglei Huang <honghuan@amd.com> writes:
>>=20
>>> Userptr-backed blobs can require a very large number of
>>> virtio_gpu_mem_entry elements when their pages are not contiguous. The
>>> guest virtio-gpu frontend forwards that entry count and does not impose
>>> the 16384-entry cap previously enforced by
>>> virtio_gpu_create_mapping_iov().
>>>
>>> Replace that QEMU-only limit with a check that the entry array size
>>> does not overflow size_t, which can happen on 32-bit hosts. Make the
>>> entry loop counter unsigned like nr_entries so it cannot overflow
>>> either. Keep the existing allocation, copy-size, and DMA mapping checks.
>>>
>>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>>> ---
>>>   hw/display/virtio-gpu.c | 12 +++++-------
>>>   1 file changed, 5 insertions(+), 7 deletions(-)
>>>
>>> diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
>>> index d248e50abcb..79968dcf12f 100644
>>> --- a/hw/display/virtio-gpu.c
>>> +++ b/hw/display/virtio-gpu.c
>>> @@ -988,16 +988,14 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>>   {
>>>       struct virtio_gpu_mem_entry *ents;
>>>       size_t esize, s;
>>> -    int e, v;
>>> +    uint32_t e;
>>> +    int v;
>>>   -    if (nr_entries > 16384) {
>>> -        qemu_log_mask(LOG_GUEST_ERROR,
>>> -                      "%s: nr_entries is too big (%d > 16384)\n",
>>> +    if (__builtin_mul_overflow(sizeof(*ents), nr_entries, &esize)) {
>>> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: entry count is too large (=
%u)\n",
>>>                         __func__, nr_entries);
>> I guess we don't have a size_t equivalent of the
>> [su]mul[32|64]_overflow
>> in host_utils?
>> I wonder if it's worth adding? The only other place that uses the
>> __builtin directly is the pixman code but usually __builtin use is
>> hidden in compiler.h to deal with potential differences amongst the
>> compilers we support.
>
> Got it, can we use g_size_checked_mul instead?

I think so, its used by nvme, although I note:

  https://gitlab.gnome.org/GNOME/glib/-/work_items/2493

so I wonder if we need a separate fix to osdep or compiler.h to assert
gsize and size_t are always equivalent. It seems like less of a problem
now we don't support 32 bit hosts.

>
>
>>=20
>>>           return -1;
>>>       }
>>> -
>>> -    esize =3D sizeof(*ents) * nr_entries;
>>>       ents =3D g_try_malloc(esize);
>>>       if (!ents && esize) {
>>>           return -1;
>>> @@ -1030,7 +1028,7 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>>                                    MEMTXATTRS_UNSPECIFIED);
>>>               if (!map) {
>>>                   qemu_log_mask(LOG_GUEST_ERROR, "%s: failed to map MMI=
O memory for"
>>> -                              " element %d\n", __func__, e);
>>> +                              " element %u\n", __func__, e);
>> If e is uint32_t we should use "%"PRIu32"\n" instead for cleanliness
>> even though we don't have to deal with 32 bit hosts anymore.
>
> Got it, will change to "%"PRIu32"\n" in next version.
>
> Regards,
> Honglei
>
>>=20
>>>                   goto err;
>>>               }
>>=20

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

