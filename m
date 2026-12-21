Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F0A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=c3aAX55f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfYx4-0003Gj-Da; Mon, 21 Dec 2026 03:41:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfYx0-0003GV-Ae; Mon, 21 Dec 2026 03:40:58 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfYwx-0007Vt-AF; Mon, 21 Dec 2026 03:40:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797842442; bh=duhrMnWAnWT9Nss0Ls7A+uhaEnJ1Dt7yv0ANMYFQ3Zg=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=c3aAX55fGlC2mdAAs5fGkWb7xnPk3dMi7hhnKcbK/hHYikudRpVdBQYPXEc9B8Byb
 opuCY4SVO1s0SehdNq4bErg4A3LuNUD7EgC40GintkPVQXxywiD+v8BV1ddLZ/R/z2
 LJ2pjYPv0Nn3I0Drf7NJ+pAezT9uf8AXBvanHLXS3DHsUfKaNzs+yp9Y7ecVgWbDrK
 YOsf+XqEtV1fS2T72uMhXgahqgI9sQyzBEaLbxBprTEbvvoS2qd8ISGmjzQ3vMykdO
 N9cvkf3NePWlHW+2ds9bgByGN4O7ikE5eLbnBOQRoHLxJkNTnh/CTosElre/kOMU0/
 3BP4ENR21S0rg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4359B1F1FB1;
 Mon, 21 Dec 2026 11:40:42 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 2AB9647D9A4;
 Mon, 21 Dec 2026 11:40:42 +0300 (MSK)
Message-ID: <f9900fa2-df8e-4fc9-92fc-4701be5019ee@tls.msk.ru>
Date: Mon, 21 Dec 2026 11:40:42 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/15] util/qemu-timer: Add optional reentrancy guard to
 the timer API
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org,
 Ilya Leoshkevich <iii@linux.ibm.com>
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?=
 <berrange@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Pavel Dovgalyuk <pavel.dovgalyuk@ispras.ru>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-3-peter.maydell@linaro.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261215190627.3850482-3-peter.maydell@linaro.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 22:06, Peter Maydell wrote:
> It's common for devices that use QEMU timers to do things in their
> timer callbacks that may either directly be a DMA operation, or to
> call out to other device models (e.g.  by setting an interrupt) that
> might indirectly trigger a DMA operation.  If the guest can arrange
> for that DMA operation to be to an address which is in the device's
> own memory-mapped registers, the device code will be re-entered in a
> way it doesn't expect.
> 
> Our mechanism for avoiding that is the MemReentrancyGuard.  We
> automatically set that when calling into a device's memory operation
> read and write functions, and if the device directly uses the QEMUBH
> API they can ask for the BH callbacks to be guarded (via e.g.
> aio_bh_new_guarded() or qemu_bh_new_guarded()), but for a timer
> callback the device has to manually enable its guard.  We did that
> for the USB XHCI device in commit f91b0544fe1f ("hw/usb/hcd-xhci: Set
> reentrancy guard in timer functions").
> 
> To make it less awkward for devices to enable a reentrancy guard for
> their timer callbacks, add support for the guard to the QEMU timer
> API, in the same way that we did for the BH API in commit 9c86c97f12
> ("async: Add an optional reentrancy guard to the BH API").
> 
> In this commit, we add the MemReentrancyGuard pointer to the QEMU
> timer struct, and if it is set we engage it across the callback.
> This will do nothing yet because we don't expose any API changes to
> allow it to be set up when the timer is initialized.
> 
> Note that it is OK to write to reentrancy_guard->engaged_in_io even
> after the callback has returned and potentially might have e.g.
> deleted a timer, because we are going to require that the guard
> structure itself remains valid.  The expected guard is the one in the
> DeviceState struct, and devices shouldn't be deleting themselves in
> timer callbacks, so this should be OK.  (It's also an implicit
> requirement for other uses of the reentrancy guard mechanism.)
> 
> Cc: qemu-stable@nongnu.org

This patch were tagged for-stable, for obvious reasons.
However, it does not apply to 10.0.x stable series directly,
because it lacks this commit:

f098c32db48 target/s390x: Fix infinite loop during replay
https://lore.kernel.org/qemu-devel/20251201215514.1751994-1-iii@linux.ibm.com/

which introduced timer_fire() function.

> diff --git a/util/qemu-timer.c b/util/qemu-timer.c
> index f7920130854..6658e5e623d 100644
> --- a/util/qemu-timer.c
> +++ b/util/qemu-timer.c
...
> +    if (reentrancy_guard) {
> +        reentrancy_guard->engaged_in_io = last_engaged_in_io;
> +    }
> +}
> +
>   static void timer_fire(CPUState *cpu, run_on_cpu_data data)
>   {
>       QEMUTimer *t = data.host_ptr;
>   
> -    t->cb(t->opaque);
> +    timer_run_callback(t->cb, t->opaque, t->reentrancy_guard);
>   }
Now, should I drop this change in timer_fire(), or pick f098c32db48
(Fix infinite loop) to 10.0.x?

It's trivial to drop this hunk, but is f098c32db48 not needed in 10.0.x?
Ilya, Alex, Pavel?

Thankks,

/mjt

