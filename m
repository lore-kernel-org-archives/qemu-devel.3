Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14EE606A335
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=lRhtwfOg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ2LB-0000Bf-8r; Thu, 03 Dec 2026 03:38:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZ2LA-0000BR-0J; Thu, 03 Dec 2026 03:38:56 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZ2L7-0007D2-CX; Thu, 03 Dec 2026 03:38:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796287129; bh=XlyuUAdU+VzVa0Z3yRryFSIo1ds2gLzUgxNNfaklRPc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=lRhtwfOgy3hxQDhU2943ghOyYL4EFQ0jWE4a4m60IpgorDd1tcm94pvGdclLKj2Lj
 3UMZShWTyywdkNfJf7hmd1ygAn3gQ6Vaz1ts+V21XDVzDFsbQQmFWBuaBYJSTSlTMx
 ul4m/J4ZTXHj9ILPuNCi0bhi5rEi3hEJg303fBN7Mu2CaWeSZAcS4cfxX7eqoaLzoa
 mftjePm9X4374H/S6Gdvhurcri6FA7vrUemp2gRsd58LehVE7XbTr4yRaTrjtKHdA1
 bcw97gHDWgDPL1WOf3uwq/hw96imscsRoeISOm/ZDkzfBqyjoxX+scmW149PK5cAm+
 0rT5uIBa0u3OA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 773401EC4A8;
 Thu, 03 Dec 2026 11:38:49 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 25BA246EAF4;
 Thu, 03 Dec 2026 11:38:49 +0300 (MSK)
Message-ID: <f1fd888b-63e2-482c-bb3a-afe01aa2466c@tls.msk.ru>
Date: Thu, 3 Dec 2026 11:38:49 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
 Feifan Qian <bea1e@proton.me>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
 <dacba9ce-4692-4393-9414-ae8f5f8b204e@tls.msk.ru>
 <948daf87c6bf1373ccbd7a6f93fe4f035c33806a.camel@infradead.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <948daf87c6bf1373ccbd7a6f93fe4f035c33806a.camel@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 03:19, David Woodhouse wrote:
> On Thu, 2026-12-03 at 00:47 +0300, Michael Tokarev wrote:
..
>> The rest seems to be something which should be in current stable series.
..
> The other three of the ones you mentioned are fixing real bugs.

How about the rest of this pull request, am I right all other changes
should go to the stable series?  So it becomes - *all* changes except
of this single 'Hold port_lock'.

Thanks!

/mjt

