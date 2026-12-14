Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35031606A686
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dupond.be header.i=@dupond.be header.a=rsa-sha256 header.s=dkim header.b=LEx+i3aP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6oA-0003zg-9u; Mon, 14 Dec 2026 09:13:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jean-louis@dupond.be>)
 id 1xd6o8-0003xY-AE; Mon, 14 Dec 2026 09:13:40 -0500
Received: from apollo.dupie.be ([2001:bc8:3f2a:101::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jean-louis@dupond.be>)
 id 1xd6o6-0007yL-N2; Mon, 14 Dec 2026 09:13:40 -0500
Received: from [IPV6:2a02:a03f:faf8:2701:d5d4:b41a:3175:be85] (unknown
 [IPv6:2a02:a03f:faf8:2701:d5d4:b41a:3175:be85])
 by apollo.dupie.be (Postfix) with ESMTPSA id 765DB1520F19;
 Mon, 14 Dec 2026 15:13:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dupond.be; s=dkim;
 t=1797257616;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JRKqONs1YeV40mIi8p7BM55k3/VTOSh3pS2aC5TAAqg=;
 b=LEx+i3aPphFdYa6Lk4AmpU0GoC0mwlAYAKMDEaVbQtS23oGjD6SRh1gbYjRtJc+mXM1VPx
 NkGHShzzO/JCPV6sx14/K7X1ZsTa41HXbPN6sF7zwOsDWmcz56B/A4M6QR8vlgmwtamYXJ
 oF4hwyuDJIBlHssw3pz5kvOVmiYAr15NYYE49kWkMy4maScL75w8exGOHRztktgj4vCKIW
 TZbzxcFiMkhFds2CCtlA1AuuX9e7FSGOjWd++ig2vMdhQ3fk9nADEbIhMD4edtWQmzW7WW
 /7W6AYyNLajS3Qg8D+vi3yQwEG41OPFdnH3KaD3xwAbO+Zsa/yQuSeWPpJw4ZQ==
Message-ID: <5efa800a-fdda-454b-b5d0-931dabc2cb0a@dupond.be>
Date: Mon, 14 Dec 2026 15:13:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] iotests/290: add test case for qemu-img measure
To: Kevin Wolf <kwolf@redhat.com>
Cc: qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Hanna Reitz <hreitz@redhat.com>, Fiona Ebner <f.ebner@proxmox.com>,
 qemu-block@nongnu.org
References: <20260915140444.1223798-1-jean-louis@dupond.be>
 <20260915140444.1223798-4-jean-louis@dupond.be> <auTr2MD-y2aJTQMK@redhat.com>
Content-Language: en-US, en-GB, nl-BE
From: Jean-Louis Dupond <jean-louis@dupond.be>
In-Reply-To: <auTr2MD-y2aJTQMK@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2001:bc8:3f2a:101::1;
 envelope-from=jean-louis@dupond.be; helo=apollo.dupie.be
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30/10/2026 20:11, Kevin Wolf wrote:
> Am 15.09.2026 um 16:04 hat Jean-Louis Dupond geschrieben:
>> We create an image, write and discard some data in it, and then create a
>> snapshot. In the snapshot we write and discard again some data.
>> Then we measure the images with the base specified to calculate the
>> merged image size. Finally we commit the image and check it's size.
>>
>> This scenario is executed for discard-no-unref enabled and disabled.
>>
>> Signed-off-by: Jean-Louis Dupond <jean-louis@dupond.be>
> You could maybe add the cases I commented on in patch 2, i.e. having an
> explicit zero cluster in the base file (which shouldn't count) and an
> encrypted base (which should count its clusters despite not having
> BDRV_BLOCK_OFFSET_VALID).
Adding some tests. Test with encrypted base it a pain, as it seems 
(found out when implementing), `bdrv_find_backing_image` breaks with 
encrypted base.
As the filename is modified to a json (containing the encryption key etc).
So not testing that for now.
> Kevin

