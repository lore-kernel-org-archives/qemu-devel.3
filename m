Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDAB606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05jPU6/d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xasng-0004jE-CH; Tue, 08 Dec 2026 05:52:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xasne-0004j4-OT
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:51:58 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xasnc-0004TV-Lw
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:51:58 -0500
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c52640e8b95so589284866b.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 02:51:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727115; cv=none;
 d=google.com; s=arc-20260327;
 b=lb39o0GofiPMSm1b8H8dhkLiEGJhf+UZYjt/ztyQTr9WGn0ECvQ2baKe0YYyhImrn6
 TQwN/bfymYCU0nifHQdKJDWYCPFjzwwDJIKvSAeuH/aa7+lUasB0WnNZ9tdAjOB2d4qT
 C8o27J5pBeOx7XfV4rbiy5NnFL5hgzUpsai29q4Uh12vAs6aDNJFskjdtMcB2KGabqDU
 inZDBb98wTi78gEWD8qL58OokLu62+K52EC4OYxuzyfFnwLLy5k8K9Y3BAnQjDw1nI17
 MzzP/SeVNMqBnckKX7kiP+T/Q2Hq2ucY0c+SoVhXyBkapdtqHpt8etrN5hoOsTsvh5tk
 ODGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CeFILmWg3SHYXZUdWTWKlh/Tu9/7VQuR517tnClIAJA=;
 fh=YQA28JB2MUC3We948DwRY5X+W+4Lh1JwSCVd9dZwBk4=;
 b=Qy9l93H6J0mcyTz34RyZQBISsJMvarla8/WVFSqYY+8MecCx/pvxgPpRUu5wF2T4PG
 GnPoCBI+SiFiWadJdzoFTPs5K4Gc+JDw7PU6G05M4nRs7oGmkm9eVDFb91sgck6xLXea
 a965gmP/RvdXniqXYYC6H6Z2m824bpOAkGR1whXuCjUILWzfqWp4TdQ/LeC7bR+bzH0z
 liiLyiV8B0Jj1uJ+3VYM/5ePQ1WQ4zmHv4p1GEIk3bGo1aAFyfKx/zCaCqQ4OpGrnv3R
 ZyXUk2CyjS+nignPJtUnIfVFjSkNKz1uNanYdoS1kzQagoKz1zKtjesT+3l2BNNIPurw
 NVAA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796727115; x=1797331915; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CeFILmWg3SHYXZUdWTWKlh/Tu9/7VQuR517tnClIAJA=;
 b=05jPU6/dhCZuSUu7BGHVO+QNmZQHup4zSkQZhufEb0xhfN68l2+K346EGFzH9arP2s
 KYwmtnXkX53xDP2kDCA6elpPw/94KoGsTaEihGg8opAMmLJTcwZUgJG9z7jaGOhuLZZg
 jGy73HRC9gPXP2bLadlk9shYTBwKAGuNSAFvvynTw1hYmrcYlQ6wSu9M7+u0YIfRRzVg
 rnzAjk0DDmfYkIcFAtCn4ckak/LNWQ62GEDLe6YzSl1tD5MKqLvMNRCkXmFgwiynCE9C
 K+RklJwxRcPaAQ1f0SrsidYw8RtRD9BKUS+mOF9xbMowRTExhekqBXo+hK+j0mXMlmMD
 +xgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727115; x=1797331915;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CeFILmWg3SHYXZUdWTWKlh/Tu9/7VQuR517tnClIAJA=;
 b=m/G/0VTsVRkZQgGOghnc9pWitxfYb0q3hHRMz6XaOtG9kDDDDj4NhM6LvwC8irl3xK
 hxxbbfMbNxjtK2SBKKZNd8zNcCiXAIb8Ttu7daHt1Qir+fzIxs8LWAek23nlaQdYDCEP
 RD7sJG9iy66vTPoz0LYwwvX2T2rjo5j2LqLNMANdsCnp29siyV5dSDMCNcP8epJn740M
 ZbMdCRi9IrJ9A/QvlHuzrWW1YW27+7SZOqAFPt8OO3oeddxG43G2OnzfS+iVSAHE2M3l
 yNHVNfV3wtqGmDnzfwqxizXn2qvHzCwFmKWYVu91uMOtucZEh87nee8WdLPdcaBocMiL
 yEhg==
X-Forwarded-Encrypted: i=1;
 AL+hErHm+W8zi0klTLFX0rc04nqxYbCnH2azWOK8RJg4pkO9e3fc8wbKh1WYXVHPi+E1jYb9Jn4JPR7QbOea@nongnu.org
X-Gm-Message-State: APuU4Z9G8F/kgIpzXMlO/tKbZ86xSL30C4Qr9rh6ClXJSuseu0WEm4ev
 dO2TwzmslE1EnoUnjxQlMg/kaik4ptJCRhvIR5gk0qdHwgnPRisvWjufgztKJvlOYovV/6NmIg+
 W1RKh2oFqbnINXHIMlasycLbEH7eJOiU=
X-Gm-Gg: AZFdTZfMnK4W7UkC4igQrzt/J5fuP+NMeIHVmtTiGuDnH6JQrFJXGKTYAdKLXd3qxqa
 rTc2TP1bt62OB5RfWCjsaIOfpKCRSKRdJi/0cgyZOsa10SBhB/uZR3qschGRsDxeDraeeLTAv7i
 aoNdtqn0TkhilEO4yfmFRxpxq3frKKQaMfNswLe5A5AeDYI+oqugghx8WfR9mL9JCwpyPaH1Kwi
 2rNVotthPf0y7RwuNTFjx0bqBSgttNGWRsBK76GGw4JQF93Ey7ljSYrdibjVPvo+wYi0DOcuTbs
 laUGlcj2WA6jgEfHqpI0zM9JxLKTwdwIu47U34ygPb1bOn3P0jd/ZE88G7b1b3EljUw4mcXykzp
 w7SWauEegjUO3V51dS1NwW2N8vJ5sSe5Y8T7klhU+HehcS59CMWWmvF2a646UtFnMQngeqPgZMR
 sqJxWYlEUH
X-Received: by 2002:a17:907:948c:b0:c52:5dca:6417 with SMTP id
 a640c23a62f3a-c52621f7052mr893854666b.23.1796727114491; Tue, 08 Dec 2026
 02:51:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-memory-class-props-v1-1-a58840aa9cd6@gmail.com>
 <c23eabfd-6884-4690-90c6-e55357ae8c20@oss.qualcomm.com>
 <3fe0ed54-e1b7-4121-ab75-9ff7181851e3@nutanix.com>
In-Reply-To: <3fe0ed54-e1b7-4121-ab75-9ff7181851e3@nutanix.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Tue, 8 Dec 2026 04:51:42 -0600
X-Gm-Features: Aa3M54pNdFvSzT0SgXf7fNrRdsvJ89g5gaBsG_8-zKXlX2w0cPc6Qh7aJ-m6qGI
Message-ID: <CAHDi9toggdYeEVNqRXjpW-bY+ZBLGpyfOejBXMQ=yTO7Wk-sKw@mail.gmail.com>
Subject: Re: [PATCH] system/memory: Convert MemoryRegion properties to class
 properties
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Xu <peterx@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On 08/12/2026 09:58, Mark Cave-Ayland wrote:
> I'm mildly interested to know if there was any measurable impact on
> memory usage, given that there are generally a lot of MemoryRegions
> around...

I didn't measure RSS with a heap profiler, so I don't have process-wide
numbers, though each MemoryRegion instance avoids allocating 4
ObjectProperty structs, 4 GHashTable nodes, and their duplicated
property name/type strings (e.g. 300 property entries on a minimal arm
'virt' board with 75 regions).

> Agreed. I'm not sure why we're adding this assert() here? If hwaddr
> changes from a uint64_t then I suspect we'd have many other issues :)
> The new class property APIs are designed to be as close to a drop in
> replacement of the object property APIs as possible to aid conversion.
> Otherwise LGTM too.

Makes sense, I just sent v2 dropping the QEMU_BUILD_BUG_ON().

Thanks for the review! :)

Best regards,
Alejandro

El mar, 8 dic 2026 a la(s) 3:58=E2=80=AFa.m., Mark Cave-Ayland
(mark.caveayland@nutanix.com) escribi=C3=B3:
>
> On 04/12/2026 11:44, Philippe Mathieu-Daud=C3=A9 wrote:
>
> > Hi Oscar,
> >
> > On 4/12/26 11:47, Oscar Alejandro S=C3=83=C2=A1nchez Lucero wrote:
> >> Instance-level property registration via object_property_add*() is
> >> deprecated in favor of class-level registration in class_init (see
> >> include/qom/object.h).
> >>
> >> Move the "container", "addr" (guarded with QEMU_BUILD_BUG_ON to
> >> ensure hwaddr remains 64-bit), "priority", and "size" properties from
> >> memory_region_initfn() to a new memory_region_class_init() callback.
> >> Because MemoryRegion objects are instantiated dozens or hundreds of
> >> times per machine (for example, 74 instances even on a minimal arm
> >> 'virt' board), registering these properties on the class eliminates
> >> redundant per-instance heap allocations and hash table insertions whil=
e
> >> allowing class-level QOM property introspection.
> >>
> >> Verified with tests/unit/check-qom-proplist, recursive QMP qom-list
> >> across all 74 MemoryRegion instances on arm 'virt', and live QMP
> >> qom-get queries on both root and mapped MMIO regions.
>
> I'm mildly interested to know if there was any measurable impact on
> memory usage, given that there are generally a lot of MemoryRegions
> around...
>
> > Just curious, is it done with LLM?
> >
> >>
> >> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.=
com>
> >> ---
> >>   system/memory.c | 40 +++++++++++++++++++++++-----------------
> >>   1 file changed, 23 insertions(+), 17 deletions(-)
> >>
> >> diff --git a/system/memory.c b/system/memory.c
> >> index 56c5dd6c8a..3880e0ee27 100644
> >> --- a/system/memory.c
> >> +++ b/system/memory.c
> >> @@ -1285,23 +1285,6 @@ static void memory_region_initfn(Object *obj)
> >>       mr->destructor =3D memory_region_destructor_none;
> >>       QTAILQ_INIT(&mr->subregions);
> >>       QTAILQ_INIT(&mr->coalesced);
> >> -
> >> -    object_property_add_link(obj, "container",
> >> -                             TYPE_MEMORY_REGION,
> >> -                             (Object **)&mr->container,
> >> -                             NULL, /* read-only: no check means no
> >> setter */
> >> -                             0);
> >> -
> >> -    object_property_add_uint64_ptr(OBJECT(mr), "addr",
> >> -                                   &mr->addr, OBJ_PROP_FLAG_READ);
> >> -    object_property_add(OBJECT(mr), "priority", "int32",
> >> &int32_type_info,
> >> -                        memory_region_get_priority,
> >> -                        NULL, /* memory_region_set_priority */
> >> -                        NULL, NULL);
> >> -    object_property_add(OBJECT(mr), "size", "uint64", &uint64_type_in=
fo,
> >> -                        memory_region_get_size,
> >> -                        NULL, /* memory_region_set_size, */
> >> -                        NULL, NULL);
> >>   }
> >>   static void iommu_memory_region_initfn(Object *obj)
> >> @@ -3650,11 +3633,34 @@ void __attribute__((weak))
> >> fuzz_dma_read_cb(size_t addr,
> >>   }
> >>   #endif
> >> +static void memory_region_class_init(ObjectClass *oc, const void *dat=
a)
> >> +{
> >> +    object_class_property_add_link(oc, "container",
> >> +                                   TYPE_MEMORY_REGION,
> >> +                                   offsetof(MemoryRegion, container),
> >> +                                   NULL, /* read-only: no setter */
> >> +                                   0);
> >> +
> >> +    QEMU_BUILD_BUG_ON(sizeof_field(MemoryRegion, addr) !=3D
> >> sizeof(uint64_t));
> >
> > The assert out of nowhere is surprising when reading the code.
> > Maybe move the commit comment in the code instead? But I doubt
> > we need to check. Cc'ing Mark who did previous conversions of
> > this API. LGTM otherwise.
>
> Agreed. I'm not sure why we're adding this assert() here? If hwaddr
> changes from a uint64_t then I suspect we'd have many other issues :)
> The new class property APIs are designed to be as close to a drop in
> replacement of the object property APIs as possible to aid conversion.
>
> >> +    object_class_property_add_uint64_ptr(oc, "addr",
> >> +                                         offsetof(MemoryRegion, addr)=
,
> >> +                                         OBJ_PROP_FLAG_READ);
> >> +    object_class_property_add(oc, "priority", "int32", &int32_type_in=
fo,
> >> +                              memory_region_get_priority,
> >> +                              NULL, /* memory_region_set_priority */
> >> +                              NULL, NULL);
> >> +    object_class_property_add(oc, "size", "uint64", &uint64_type_info=
,
> >> +                              memory_region_get_size,
> >> +                              NULL, /* memory_region_set_size, */
> >> +                              NULL, NULL);
> >> +}
> >> +
> >>   static const TypeInfo memory_region_info =3D {
> >>       .parent             =3D TYPE_OBJECT,
> >>       .name               =3D TYPE_MEMORY_REGION,
> >>       .class_size         =3D sizeof(MemoryRegionClass),
> >>       .instance_size      =3D sizeof(MemoryRegion),
> >> +    .class_init         =3D memory_region_class_init,
> >>       .instance_init      =3D memory_region_initfn,
> >>       .instance_finalize  =3D memory_region_finalize,
> >>   };
> >>
> >> ---
> >> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> >> change-id: 20261204-memory-class-props-6469c2a680c1
> >>
> >> Best regards,
> >> --
> >> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> Otherwise LGTM too.
>
>
> ATB,
>
> Mark.
>

