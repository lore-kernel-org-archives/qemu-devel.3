Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330C5606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b=HWk68StB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xarRp-0007HP-4i; Tue, 08 Dec 2026 04:25:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xarRn-0007HD-Is
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:25:19 -0500
Received: from smtpx.feld.cvut.cz ([2001:718:2:1516::210:153]
 helo=smtpx.fel.cvut.cz)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xarRk-0002OT-Ko
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:25:19 -0500
Received: from localhost (unknown [192.168.200.27])
 by smtpx.fel.cvut.cz (Postfix) with ESMTP id 13E59D833;
 Tue, 08 Dec 2026 10:25:09 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id Xfz-3c9J1h3O; Tue,  8 Dec 2026 10:25:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fel.cvut.cz;
 s=felmail; t=1796721907;
 bh=+soVVXtjwKu/fSUeIyDbG3p3bdtFB2PTKUvoNEKdQzQ=;
 h=From:To:Subject:Date:Cc:References:In-Reply-To:From;
 b=HWk68StB94ZRX0jcSoSxKnpJhP+4cbLZdbR0ciFbj8FhUe9KAu26THsmeVeC5FTvW
 ryhjgPPC9Xjsh2gEoUjxyNpmFYP2g9BDSgrS7D+KwEBRV/XxMmsmzpko/OhWXevoXT
 uFGBuyx9FSkJuahXUjX8lpL8BBw2lQEbiWLzeCAvBe2geXJRSbwxaxxlg9Y0YrnJk4
 7aQQsLMQs4t896UPGKEHZx/UU/lhJrGcejqAHcM/PUpbWJQyQK+4gT6lvzyH2Izmaw
 GXMXY5sn3IOVUoh3fdyOgWab6iiUfRqzjvn8i0vH5KjfJ4RzAUjYPrlMYGGm5Sd7vW
 GEOQqcfhBvIWQ==
Received: from baree.pikron.com (static-84-242-78-234.bb.vodafone.cz
 [84.242.78.234])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pisa)
 by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id 3192ED831;
 Tue, 08 Dec 2026 10:25:07 +0100 (CET)
From: Pavel Pisa <pisa@fel.cvut.cz>
To: Dzulfikar Ats Tsauri <dzulfikar.at@gmail.com>
Subject: Re: [PATCH] hw/net/can/ctucan: report fault confinement state,
 raise FCSI on enable
Date: Tue, 8 Dec 2026 10:25:06 +0100
User-Agent: KMail/1.9.10
Cc: qemu-devel@nongnu.org, Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 "Philippe =?utf-8?q?Mathieu-Daud=C3=A9?=" <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>
References: <CAEmBMp=RoDSKfBByo75OshYN4vK3yRgPM++yJsewBSioOb6odw@mail.gmail.com>
 <179665514298.4099859.4937834481422586881@gmail.com>
In-Reply-To: <179665514298.4099859.4937834481422586881@gmail.com>
X-KMail-QuotePrefix: > 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <202612081025.06850.pisa@fel.cvut.cz>
Received-SPF: pass client-ip=2001:718:2:1516::210:153;
 envelope-from=pisa@fel.cvut.cz; helo=smtpx.fel.cvut.cz
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, NICE_REPLY_A=-1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Dzulfikar Ats Tsauri,

thanks for the contribution and I am confirming plea
to Philippe or Peter to push change into mainline

On Monday 07 of December 2026 15:52:22 Dzulfikar Ats Tsauri wrote:
> Ping.
>
> This patch makes the CTU CAN FD model report its fault confinement
> state and raise FCSI when the controller is enabled, so the Linux
> ctucanfd driver sees the controller as ERROR-ACTIVE as it does on
> real hardware.
>
> https://lore.kernel.org/qemu-devel/CAEmBMp=RoDSKfBByo75OshYN4vK3yRgPM++yJse
>wBSioOb6odw@mail.gmail.com/

Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>

The integration of the patch helps to make model
more close to the real HW.

I am adding remark there, that if he error and
the bus-off state should be emulated in the
future then even such transition should set
interrupt.

You set bus-off state by ctucan_fault_confinement_reset
only when the core is disable and in this case it
is correct that interrupt is note generated, the same
holds for initial model state setup and initialization.

Best wishes,

                Pavel Pisa
    phone:      +420 603531357
    e-mail:     pisa@cmp.felk.cvut.cz
    Department of Control Engineering FEE CVUT
    Karlovo namesti 13, 121 35, Prague 2
    university: http://control.fel.cvut.cz/
    personal:   http://cmp.felk.cvut.cz/~pisa
    social:     https://social.kernel.org/ppisa
    projects:   https://www.openhub.net/accounts/ppisa
    CAN related:http://canbus.pages.fel.cvut.cz/
    RISC-V education: https://comparch.edu.cvut.cz/
    Open Technologies Research Education and Exchange Services
    https://gitlab.fel.cvut.cz/otrees/org/-/wikis/home

