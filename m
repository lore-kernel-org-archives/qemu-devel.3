Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EC0606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:56:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYlkm-0007HJ-4W; Wed, 02 Dec 2026 09:56:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xYlkg-0007Gu-Bw; Wed, 02 Dec 2026 09:56:11 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xYlke-00077V-Fy; Wed, 02 Dec 2026 09:56:10 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id C87D960C166;
 Wed, 02 Dec 2026 15:56:03 +0100 (CET)
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id fV2Ewg9aQGA9; Wed,  2 Dec 2026 15:56:01 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id C81D060C16B; Wed, 02 Dec 2026 15:56:01 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id C59A413B53E;
 Wed, 02 Dec 2026 15:56:01 +0100 (CET)
Date: Wed, 2 Dec 2026 15:56:01 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Narayana Murty N <nnmlinux@linux.ibm.com>
cc: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org, 
 qemu-ppc@nongnu.org, aik@amd.com, avnish@linux.ibm.com, 
 pbonzini@redhat.com, th.huth@posteo.eu, sbhat@linux.ibm.com, 
 harshpb@linux.ibm.com, amachhiw@linux.ibm.com, rathc@linux.ibm.com, 
 philmd@linaro.org, npiggin@gmail.com, marcandre.lureau@redhat.com, 
 fam@euphon.net, alex.bennee@linaro.org, richard.henderson@linaro.org
Subject: Re: [RFC PATCH v2 8/8] ppc/spapr: implement vscsi-report-luns
 call-method for PAPR vSCSI
In-Reply-To: <002d224d-fe45-4435-bd77-54e6933fba5c@linux.ibm.com>
Message-ID: <479823a7-d841-1be4-d972-7dc78355d1f0@eik.bme.hu>
References: <20261002052605.605858-1-uverma@linux.ibm.com>
 <20261002052605.605858-9-uverma@linux.ibm.com>
 <242e1462-9256-b115-e68c-f20aeb25dda4@eik.bme.hu>
 <e189ed9f-e2af-4e3e-8baa-7b1f1c9311ac@linux.ibm.com>
 <002d224d-fe45-4435-bd77-54e6933fba5c@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
Received-SPF: pass client-ip=152.66.115.2; envelope-from=balaton@eik.bme.hu;
 helo=zero.eik.bme.hu
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026, Narayana Murty N wrote:
> Hi
>
> On 08/10/26 2:55 PM, Utkarsh Verma wrote:
>> 
>> 
>> On 10/8/26 12:01 AM, BALATON Zoltan wrote:
>>> On Fri, 2 Oct 2026, uverma@linux.ibm.com wrote:
>>>> From: Utkarsh Verma <uverma@linux.ibm.com>
>>>> 
>>>> GRUB (grub-core/disk/ieee1275/ofdisk.c) calls "vscsi-report-luns" on
>>>> any PAPR virtual SCSI controller ihandle to enumerate attached LUNs
>>>> before attempting to boot from disk. Without this method VOF returns
>>>> PROM_ERROR and GRUB cannot find vSCSI disks.
>>>> 
>>>> Add vof_vscsi_report_luns() to build the LUN response table in guest
>>>> memory and wire it into vof_call_method().
>>> 
>>> These should go to spapr_vof.c too as they are spapr specific.
>>> 
>>> Regards,
>>> BALATON Zoltan
>>> 
>> Sure, will move all this implementation to spapr_vof.c and just add a 
>> vscsi_report_luns kind of callback function in VofMachineIfClass and just 
>> call that hook from here.
> I agree with moving the implementation to spapr_vof.c.
>
> Instead of introducing a callback specific to vscsi-report-luns,
> would it make sense to introduce a generic machine-specific
> call-method hook in VofMachineIfClass?
>
> This would allow the machine implementation to handle its own
> firmware-specific methods without extending the generic VOF
> interface for each new method.

I don't remember the details and haven't checked so it's just a generic 
comment but I think if something is part of the OF standard or recommended 
binding which is followed by all OF implementations then it should go in 
the generic vof.c and parts that are strictly machine specific and 
different on different machines should be provided by VofMachineIfClass so 
the code can be best shared between machines. If something generic is 
implemented by a machine then other machines will need to duplicate it so 
pushing down everything into VofMachineIfClass may not always be the best 
way but I don't know where this vscsi_report_luns method falls. If it's 
only an spapr thing it could be machine specific if it's something OF 
generally does then I'd split it into generic and machine specific parts 
and let the machine only provide the block device sharing the generic code 
for other machines. Or we could have a machine specific call-method with 
shared common functionality handled in vof.c and then pass the call to 
machine specific implementation to let the machine handle it if there's 
no shared implementation. Maybe that's what you meant?

Regards,
BALATON Zoltan

