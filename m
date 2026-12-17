Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2D4606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=UyBSAaRc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=osdev.it header.i=@osdev.it header.a=rsa-sha256 header.s=purelymail3 header.b=gDGXYYsf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=b/ZR0sqZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:In-Reply-To:MIME-Version:References:Subject:To:
	Date; bh=UqsE/e0g+k9zJQvRUy/4gAWFEYPEcLzs34yEhAq1bM4=; b=UyBSAaRcf/ISrRxmzhr1
	5P2hR1VJGg8BUhr4jghklt6A+XliipRvq1+6CW9rgrLtLBQTaWERce14db6oL/xR5GASMDvJzTfP9
	/1lzxvW1dWl4nucYs7fu8QjFUlKGuOBp8G5pyXIFlX6cH3cA+1ML+isRVdj8nXmlbMUOGVaCktlkj
	PUMLRhteQSQDLUZaNfwI/wtlKHRZMAkuLb1bUQXXcYKCI0qfh7R3xnwXxxBONPO6pnBGM2xsBkR5A
	DedGscZhOqxz9I7ZWMXCjvKf4lLSVf6A6FjnvBA9gUn3auNcP7Kw4UgJZpEO5vKSy1KCJgt3LDLAZ
	QMNGLrtLgFE2xw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKGG-0000AU-C2; Thu, 17 Dec 2026 17:47:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xeEHn-00063b-V9
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:25:12 -0500
Received: from sendmail.purelymail.com ([34.202.193.197])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xeEHM-0007HZ-T1
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:24:34 -0500
DKIM-Signature: a=rsa-sha256;
 b=gDGXYYsfoMwYvCLPh7kTquPymbkAoErrriQrixzGxL6Qj3G3L1zOdqPhn1F/OVeC4C+WYtj2iNRBY+5hzVhAq3vsW5FqGWGUXQNILGXBvjKd4t/7wdrjjpY4MPybNWhYwKLgiRh79vhKUvCf3+f0uvYFH6X5ifsDt7NP3v3T2Y/9rUdJoKTfIGLYjhzJtgVX9kWUudLOPsxjf/CivYXAC26H+c+1kNC4SE+cD+uVHUSkUpJrOLNVf7GsjAQWskRuSo2Ywzxzlb8HVbmVkmszO3hGlq4oRxmWa5BH3feEA1acb+4inO0obwKGPmcxrqkLHpG5kB71p48qyYt0EYsFQQ==;
 s=purelymail3; d=osdev.it; v=1;
 bh=4pUhccSEr6FXtEkVCH05gf2pYNFjT0rzPp4dcTj3p8A=;
 h=Received:Date:From:To:Subject:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=b/ZR0sqZ07r0PjOxswugPLYabYwY4VPuF8r7mOeuFM4UnAMdLqungcIxmz8YUP+nBG7f6oqmb75zX19eKla1rwp2LayYRUBuX0u0sHstwUdPeEATNMOAm9zRLYQ/UPYm4MxRQs8N2CY9kefAdzPni9xEdLOYxZ6akB5m0Me7vxo7lWhlbFbvOhMHctwS1dV//sUTN5h9RGPAfTbMlg8108UAYJ12OG0TXVq3bCO64wYfkitL6ZNO9bYO3iz3zacB5Qq/cuh6uy17eF6jGKEnNnIGSaXVBz3jw2gX2inxdG9XnOhHUjf6yjH2AFQuNbmJ9uCKpjoIL1CNEPbzDa041Q==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=4pUhccSEr6FXtEkVCH05gf2pYNFjT0rzPp4dcTj3p8A=;
 h=Feedback-ID:Received:Date:From:To:Subject:Message-ID; 
Feedback-ID: 1915243:72369:null:purelymail
X-Pm-Original-To: qemu-devel@nongnu.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1955887502; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 16:24:00 +0000 (UTC)
Date: Thu, 17 Dec 2026 17:23:57 +0100
To: Ani Sinha <anisinha@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>, 
 qemu-devel <qemu-devel@nongnu.org>, Stefan Hajnoczi <stefanha@redhat.com>, 
 "Michael S . Tsirkin" <mst@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH] MAINTAINERS: Update Stefano Garzarella's email address
Message-ID: <ayQMLxS8GuQkc0S0@sgarzare-osdev>
References: <20261217152801.745877-1-sgarzare@redhat.com>
 <CB087BCB-44B5-420E-B17F-FB14AF997343@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CB087BCB-44B5-420E-B17F-FB14AF997343@redhat.com>
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Received-SPF: pass client-ip=34.202.193.197; envelope-from=sgarzare@osdev.it;
 helo=sendmail.purelymail.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:31:17 -0500
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-to:  Stefano Garzarella <sgarzare@osdev.it>
From:  Stefano Garzarella via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 09:43:18PM +0530, Ani Sinha wrote:
>
>
>> On 17 Dec 2026, at 8:58=E2=80=AFPM, Stefano Garzarella <sgarzare@redhat.=
com> wrote:
>>
>> From: Stefano Garzarella <sgarzare@redhat.com>
>>
>> Switch to a personal email account.
>>
>> Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>
>
>Reviewed-by: Ani Sinha <anisinha@redhat.com>
>
>> ---
>> MAINTAINERS | 8 ++++----
>> .mailmap    | 1 +
>> 2 files changed, 5 insertions(+), 4 deletions(-)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index e35c8d865a..85d6e0c9d6 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -2547,7 +2547,7 @@ F: docs/specs/iommu-testdev.rst
>>
>> vhost
>> M: Michael S. Tsirkin <mst@redhat.com>
>> -R: Stefano Garzarella <sgarzare@redhat.com>
>> +R: Stefano Garzarella <sgarzare@osdev.it>
>> S: Supported
>> F: hw/*/*vhost*
>> F: docs/system/devices/virtio/vhost-user*
>> @@ -2563,7 +2563,7 @@ F: tests/functional/x86_64/test_vhost_user_bridge.=
py
>>
>> vhost-user protocol
>> M: Michael S. Tsirkin <mst@redhat.com>
>> -R: Stefano Garzarella <sgarzare@redhat.com>
>> +R: Stefano Garzarella <sgarzare@osdev.it>
>> L: vhost-user@lists.linux.dev
>> S: Supported
>> F: docs/interop/vhost-user*
>> @@ -4209,7 +4209,7 @@ F: tests/uefi-test-tools/
>>
>> IGVM Firmware
>> M: Gerd Hoffmann <kraxel@redhat.com>
>> -M: Stefano Garzarella <sgarzare@redhat.com>
>> +M: Stefano Garzarella <sgarzare@osdev.it>
>> M: Ani Sinha <anisinha@redhat.com>
>> S: Maintained
>> F: backends/igvm*.c
>> @@ -4527,7 +4527,7 @@ F: block/win32-aio.c
>>
>> Linux io_uring
>> M: Stefan Hajnoczi <stefanha@redhat.com>
>> -R: Stefano Garzarella <sgarzare@redhat.com>
>> +R: Stefano Garzarella <sgarzare@osdev.it>
>> L: qemu-block@nongnu.org
>> S: Maintained
>> F: block/io_uring.c
>
>
>Not sure if its worth updating these as well

Good question, what is the common practice?

That said, I can even remove them, not sure why I put those, maybe some=20
headers copied.

Thanks,
Stefano

>
>backends/hostmem-shm.c: *   Stefano Garzarella <sgarzare@redhat.com>
>pc-bios/optionrom/optrom.h: *     Stefano Garzarella <sgarzare@redhat.com>
>pc-bios/optionrom/optrom_fw_cfg.h: *     Stefano Garzarella <sgarzare@redh=
at.com>
>pc-bios/optionrom/pvh.S: *   Authors: Stefano Garzarella <sgarzare@redhat.=
com>
>pc-bios/optionrom/pvh_main.c: *     Stefano Garzarella <sgarzare@redhat.co=
m>
>
>> diff --git a/.mailmap b/.mailmap
>> index c44990fd3d..960bb9f62b 100644
>> --- a/.mailmap
>> +++ b/.mailmap
>> @@ -124,6 +124,7 @@ Roman Bolshakov <rbolshakov@ddn.com> <r.bolshakov@ya=
dro.com>
>> Sriram Yagnaraman <sriram.yagnaraman@ericsson.com> <sriram.yagnaraman@es=
t.tech>
>> Stefan Brankovic <stefan.brankovic@syrmia.com> <stefan.brankovic@rt-rk.c=
om.com>
>> Stefan Weil <sw@weilnetz.de> Stefan Weil <stefan@weilnetz.de>
>> +Stefano Garzarella <sgarzare@osdev.it> Stefano Garzarella <sgarzare@red=
hat.com>
>> Song Gao <17746591750@163.com> <gaosong@loongson.cn>
>> Taylor Simpson <ltaylorsimpson@gmail.com> <tsimpson@quicinc.com>
>> Yongbok Kim <yongbok.kim@mips.com> <yongbok.kim@imgtec.com>
>> --
>> 2.56.1
>>
>>
>
>

