Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7F9606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ABgNvPdM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xae8f-0000Bf-Kx; Mon, 07 Dec 2026 14:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dmitry.osipenko@collabora.com>)
 id 1xae8d-0000BV-T8
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:12:40 -0500
Received: from sender5-op-o11.zoho.com ([165.173.182.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dmitry.osipenko@collabora.com>)
 id 1xae8b-0001YJ-Tk
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:12:39 -0500
ARC-Seal: i=1; a=rsa-sha256; t=1796670742; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=EmtbH928gtQa3OmxCQC4H4hTJ5GHYGfX+PKC++aShA3vGXOi2G9qzzyj6skm2GBusW5TFBzwGvI6LJt29MNAvkhS2/j7ps4RF3y2GSbaeUQSzgJVBR0LEoAQZy/+z1t+STMDB3kgXPDg4mCN8gU4Ot61pQ4iRIGcS+aYOIxNLlU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796670742;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=yvluETAq8T3O0PIS/kup7EwptMshtaTzWyIeCrxrYJE=; 
 b=RjPKT1Ct7+d54AC1Y1pyfN2eSSwAQ/KdVfTs5cE4W6fJfM62XndO/FKahEmyHV/UFj/qXfF5xDSdoEexyiY10JLhiwg01vdWmkkpy36grrcSKm22pdv+p1rECPGfK8XBV7J1irUuR1I5eVemDAiRYbgrR0p9lh2Xp2CNrbe5V7Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=dmitry.osipenko@collabora.com;
 dmarc=pass header.from=<dmitry.osipenko@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=ABgNvPdM3FBBbmscJMC1AU0NtKUeSRhYc+7rECKSnBp/9wsBxaaOJfhBt2xO4+/oxjJFwtZsmlbYoXvfqRpZxBT+AFmjiUQlNDV5LIduPVnY7BoiA8wLtXrd7D1d+qzgomlZt1YRnPZ+GLgiDeB8D66S8nqI/W52Vn1dAk9y3Ek=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=yvluETAq8T3O0PIS/kup7EwptMshtaTzWyIeCrxrYJE=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796670738001704.8923514761567;
 Mon, 7 Dec 2026 11:12:18 -0800 (PST)
Message-ID: <b46e00e5-5ae2-4848-9aa3-fd89df0fc646@collabora.com>
Date: Mon, 7 Dec 2026 22:12:10 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v8 3/5] virtio-gpu: remove the artificial IOV mapping
 limit
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 "Huang, Honglei" <honghuan@amd.com>
Cc: odaki@rsg.ci.i.u-tokyo.ac.jp, Ray.Huang@amd.com, mst@redhat.com,
 cohuck@redhat.com, pbonzini@redhat.com, qemu-devel@nongnu.org
References: <20261203014352.1792475-1-honghuan@amd.com>
 <20261203014352.1792475-4-honghuan@amd.com> <87o6b1xl8i.fsf@draig.linaro.org>
 <84c11e09-3926-4b93-9533-cb83439374d7@amd.com>
 <8733sar76a.fsf@draig.linaro.org>
Content-Language: en-US
From: Dmitry Osipenko <dmitry.osipenko@collabora.com>
In-Reply-To: <8733sar76a.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
Received-SPF: pass client-ip=165.173.182.11;
 envelope-from=dmitry.osipenko@collabora.com; helo=sender5-op-o11.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 14:15, Alex Bennée wrote:
> "Huang, Honglei" <honghuan@amd.com> writes:
> 
>> On 12/4/2026 8:51 PM, Alex Bennée wrote:
>>> Honglei Huang <honghuan@amd.com> writes:
>>>
>>>> Userptr-backed blobs can require a very large number of
>>>> virtio_gpu_mem_entry elements when their pages are not contiguous. The
>>>> guest virtio-gpu frontend forwards that entry count and does not impose
>>>> the 16384-entry cap previously enforced by
>>>> virtio_gpu_create_mapping_iov().
>>>>
>>>> Replace that QEMU-only limit with a check that the entry array size
>>>> does not overflow size_t, which can happen on 32-bit hosts. Make the
>>>> entry loop counter unsigned like nr_entries so it cannot overflow
>>>> either. Keep the existing allocation, copy-size, and DMA mapping checks.
>>>>
>>>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>>>> ---
>>>>    hw/display/virtio-gpu.c | 12 +++++-------
>>>>    1 file changed, 5 insertions(+), 7 deletions(-)
>>>>
>>>> diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
>>>> index d248e50abcb..79968dcf12f 100644
>>>> --- a/hw/display/virtio-gpu.c
>>>> +++ b/hw/display/virtio-gpu.c
>>>> @@ -988,16 +988,14 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>>>    {
>>>>        struct virtio_gpu_mem_entry *ents;
>>>>        size_t esize, s;
>>>> -    int e, v;
>>>> +    uint32_t e;
>>>> +    int v;
>>>>    -    if (nr_entries > 16384) {
>>>> -        qemu_log_mask(LOG_GUEST_ERROR,
>>>> -                      "%s: nr_entries is too big (%d > 16384)\n",
>>>> +    if (__builtin_mul_overflow(sizeof(*ents), nr_entries, &esize)) {
>>>> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: entry count is too large (%u)\n",
>>>>                          __func__, nr_entries);
>>> I guess we don't have a size_t equivalent of the
>>> [su]mul[32|64]_overflow
>>> in host_utils?
>>> I wonder if it's worth adding? The only other place that uses the
>>> __builtin directly is the pixman code but usually __builtin use is
>>> hidden in compiler.h to deal with potential differences amongst the
>>> compilers we support.
>>
>> Got it, can we use g_size_checked_mul instead?
> 
> I think so, its used by nvme, although I note:
> 
>    https://gitlab.gnome.org/GNOME/glib/-/work_items/2493
> 
> so I wonder if we need a separate fix to osdep or compiler.h to assert
> gsize and size_t are always equivalent. It seems like less of a problem
> now we don't support 32 bit hosts.
Good point about 32bit, forgot it was deprecated.

-- 
Best regards,
Dmitry

