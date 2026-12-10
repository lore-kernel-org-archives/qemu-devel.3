Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472A1606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=hXioIF+O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkBd-0008La-9O; Thu, 10 Dec 2026 14:52:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xbkBa-0008Kp-Nh; Thu, 10 Dec 2026 14:52:14 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xbkBY-0006wF-7Q; Thu, 10 Dec 2026 14:52:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796932308; bh=tsmVFOMI9agE+oREK9LXwY0msUqffBspxVmt/UfHsBk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=hXioIF+OMfwccPv0kx32z7ZCpjVK40GVWmmRErvbHRL+gXACb8ADkQvf5Gl+euTSm
 kFNltEcRMHx5Xp9I0olODVkwQNL9kReYAMOc3ywGtZRgCp1P/3mGdm8B2JN7EmOQt8
 mSv3NPIiiYR0ef5Jae/KCqWGFJtwtXTfr/L1Uq75SEob4Acs5+xmM6Nh3h9ZRLyRDG
 fc5pEhuA1TyeTby+HQTc32lskgz14GRk81vMoxATE8wbHUFI8fyjEqQR2XX15fx5RG
 aC3mFngpAU+5cFR7NQbYge7BbG0hkBxt2yvWzWQroAMn+3XBtTnLU4B6Ri8SYGGDM7
 iZEcl1qqwtSBw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id BE10A1EEB44;
 Thu, 10 Dec 2026 22:51:48 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id A0C20475920;
 Thu, 10 Dec 2026 22:51:48 +0300 (MSK)
Message-ID: <77862d77-74c4-4c90-8c6e-f4e197472dc3@tls.msk.ru>
Date: Thu, 10 Dec 2026 22:51:48 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6] hw/net: at least one TX queue and RX queue
To: Andrew Nguyen <xmphyr@gmail.com>, qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter
 <kmehltretter@gmail.com>, Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261203-4729-out-of-bounds-rx-interrupt-idx-v6-1-6a0a4066fcce@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261203-4729-out-of-bounds-rx-interrupt-idx-v6-1-6a0a4066fcce@gmail.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 07:44, Andrew Nguyen wrote:
> Previously, there was no check for a minimum number of queues when
> validating a VMXNET3 configuration. Therefore, a migration state with
> zero RX queues and zero TX queues would be valid, meaning there are no
> interrupt indices to validate.
> 
> This change will require at least one RX queue and one TX queue. Although
> there's no public specification for the minimum, zero queues just doesn't
> make sense. Guest software doesn't tend to program zero queues and other
> parts of vmxnet3.c implicitly assume a non-zero number of queues (e.g.,
> vmxnet3_indicate_packet():1052).
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4729
> Reported-by: Karl Mehltretter <kmehltretter@gmail.com>

I'm picking this up for the stable qemu series - OOB access isn't nice.

BTW, there's a small issue in the subject: it should be "hw/net/vmxnet3",
since this change is specific to this device only, not to all net/*.
(I'm fixing the subject line on pick-up).

Please let me know if I should not pick this to the stable series.

Thanks,

/mjt

