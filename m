Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B38606A33E
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LA2QJWeG;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HdjBM49T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVS3-000304-Mh; Fri, 04 Dec 2026 10:43:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xZVRq-0002zC-0U
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:43:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xZVRo-0005id-DW
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:43:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796399022;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=c7akUcB83BXpuNTOMEs+yjBb7RuxjWoum1TUtCmgj+Q=;
 b=LA2QJWeGJE6TFP/B2/WUwjW93Dq7ywDnapyA/4iLdFJWSzDcv1qRHkPxomd1u5LMdaFWhu
 mj+dv9am8itpUsK0FpYwYPb49RHh27Xg3YqcUe4A8eAwQ7XjJ+GW8YhdE2czNHhxTnnCBo
 KnsDNJu25Wm+li9iJ/sBZ24evJf5qFM=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-687-O9-yOvPCNKikOp9mMpyaHg-1; Fri, 4 Dec 2026 15:43:40 +0000
X-MC-Unique: O9-yOvPCNKikOp9mMpyaHg-1
X-Mimecast-MFC-AGG-ID: O9-yOvPCNKikOp9mMpyaHg_1796399020
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3aed37745bcso1877218a91.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796399019; x=1797003819; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=c7akUcB83BXpuNTOMEs+yjBb7RuxjWoum1TUtCmgj+Q=;
 b=HdjBM49T1ZTfwBoOy2dJV9H3XtMGYgVbyC9YkNtEziboOuUl03qh3+oY/r9FHmrU2w
 hynIJTD6GkgFASKigaioFYH/lakZUmFT5MO1es0L36TWODxATHk1c8m0VEmAfhnZUsEx
 Pf0Nfal/OdgSrZ32ZejW0B2arHXD4hxC1/q69Yj4eF2EFuuMFCWBG5Nh/IljzEQtPBEA
 r+kBsxPJd6r6crmintmKA23T2jKZm9jwmQ+7YCQyaHemKQDcFYZwnx6YpMF8LKxG0pH3
 RqoN1+Ff64uD00rZEtWgpDWe5a4hD2pAPPRFDlmSHIf77Bu86z0wdlSG4OP0GEsI1mTF
 pWGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796399019; x=1797003819;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=c7akUcB83BXpuNTOMEs+yjBb7RuxjWoum1TUtCmgj+Q=;
 b=ortajd2xxDMwqoUJHFeQsR2kekojqSEUaXGQmnIntfv5A+TidSxz8eY4LE4q0XpNl5
 ycCfZBZYl1yrMfdpA6RTsMitq6skOpBoQ7CGHD+3PCpd9Ak8hWoAjUftI1UNEinhWHyz
 Ov5ayt55oJtBErmV49CyMe2WMSB0m3Ip8RLJZyLhhZkpDojGcAYaDL7n8AWkLnX/h9fY
 uDt2dQFYm92RxaoXclvtNR+I9TJ1n8LBuVcXsjPq6OYHZ61+f/4fmuDFsMVtZb3OrEJC
 0R2ix39dxZlOQgNM5NWpuMjitWesB0vl/aaGv6CXe5wxa7W9cot19QfHHMfnnrtk5nZM
 PIoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEXh/AM4+1m5+BC721csmnljXhwRA8cAqTSXSUOqjFhCtAgVoobwCgPlLv+EmGBjGTR158HhS+QCKKR@nongnu.org
X-Gm-Message-State: AB4q+uHObmJ6cOsvsxSg3sEWxvkHCkfhl1JQCYyhDAi/vttDDdIKGooK
 upVSvhtTpyigaFFutp0U9Pj8ry86F9fC3BVB8774prdB5Sl7wTBYzXsRHCoQv7i54NIm8x3Qc9I
 L3aSolG1q+zxR3ev5cbf4j4Ot4NjX1B66YxSyF9mvc/d3do6vvJTY2tVH
X-Gm-Gg: AZFdTZcI70Bfqt4Eq0EH0DeSwsMgfjk6yzNJnOACTpGiL9CiqUOjiXwzFD7rfT6T4IG
 BEojSRzUgYlUcPZ5UJW43z+sap5+MV+5G0RFbaWwM4RfJMckhz12cR56dsS4v76oUJjZW/ckiDM
 Suld/ipMs6UdYuJjvmqBFGoIkDq48U40XXX6ihnRqSmSXFJuMVG/rbgkERAyiQ4rixzYQpki2+j
 9IaBkTRUM+t7eV2uIT/BoFbgnz/K8z7aF++UfJ3X6imcMBqHvECxnf1WHx4LERfv+1PCO6jPfRa
 Gdo4lJavgSaraNyS55RmSlP7giJ83ViyTKB6VYayejp4Hj0Sv6XpV1F+Hw3X2cdxYvHsPQ2G3h9
 xCRWSmwQsHe+VlEhXo+CeuCJC8zOF0hV1W/tkv1vi1nRU+o+1t0+slz8+gPJSADa1omfRKiK/vW
 wdKcI8rxZdGQQRQa3semskFQh9
X-Received: by 2002:a17:90b:578e:b0:3b0:a1c6:95ae with SMTP id
 98e67ed59e1d1-3b5e064ab7fmr1205343a91.31.1796399019469; 
 Fri, 04 Dec 2026 07:43:39 -0800 (PST)
X-Received: by 2002:a17:90b:578e:b0:3b0:a1c6:95ae with SMTP id
 98e67ed59e1d1-3b5e064ab7fmr1205327a91.31.1796399018939; 
 Fri, 04 Dec 2026 07:43:38 -0800 (PST)
Received: from smtpclient.apple ([106.219.132.61])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc15f49sm4476712a91.5.2026.12.04.07.43.36
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:43:38 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH for-11.2-rc3] igvm: push the new cpu states after igvm
 processing into kvm
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <7f276bdf-4043-410f-a26e-f1b84943492d@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 21:13:24 +0530
Cc: Gerd Hoffmann <kraxel@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>, qemu-devel@nongnu.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <C37B6231-58AD-4652-A171-19AAEB818A49@redhat.com>
References: <20261204144016.34725-1-anisinha@redhat.com>
 <7f276bdf-4043-410f-a26e-f1b84943492d@oss.qualcomm.com>
To: =?utf-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 4 Dec 2026, at 8:19=E2=80=AFPM, Philippe Mathieu-Daud=C3=A9 =
<philmd@oss.qualcomm.com> wrote:
>=20
> Hi Ani,
>=20
> On 4/12/26 15:40, Ani Sinha wrote:
>> Once the igvm file has been processed, QEMU has new cpu states. These =
states
>> needs to be pushed into KVM before finalizing and locking in the =
launch state.
>> Fix that.
>> Signed-off-by: Ani Sinha <anisinha@redhat.com>
>> ---
>>  backends/igvm-cfg.c | 4 ++++
>>  1 file changed, 4 insertions(+)
>> diff --git a/backends/igvm-cfg.c b/backends/igvm-cfg.c
>> index 653f79bef5..7967087ff6 100644
>> --- a/backends/igvm-cfg.c
>> +++ b/backends/igvm-cfg.c
>> @@ -14,6 +14,7 @@
>>  #include "system/igvm.h"
>>  #include "system/igvm-cfg.h"
>>  #include "system/igvm-internal.h"
>> +#include "system/cpus.h"
>>  #include "system/reset.h"
>>  #include "qom/object_interfaces.h"
>>  #include "hw/core/qdev.h"
>> @@ -68,6 +69,9 @@ static void igvm_reset_hold(Object *obj, ResetType =
type)
>>      /* cleanup existing memory regions first */
>>      qigvm_cleanup_memory(igvm);
>>      qigvm_process_file(igvm, ms, false, &error_fatal);
>> +
>> +    /* push the new cpu state to kvm */
>> +    cpu_synchronize_all_post_init();
>=20
> I'm suspicious about a such call from hw, as I'd expect more
> to be necessary from KVM perspective, like kvm_reset_vmfd().

Yeah we need to check if the guest state was rebuilt. I need to take a =
look at this more closely.=20

>=20
> I'm surprised this is discovered at rc3, this is a kind of
> invasive change.

Yes, let=E2=80=99s drop this for rc3. We can target the fix for next =
release.

>=20
>>  }
>>    static void igvm_reset_exit(Object *obj, ResetType type)



