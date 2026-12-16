Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F711606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=GWSnNUtD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlN4-0007nr-4W; Wed, 16 Dec 2026 04:32:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xdlN2-0007n8-MF
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:32:24 -0500
Received: from smtpout10.mo536.mail-out.ovh.net ([51.210.91.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xdlMz-0003cp-Eh
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:32:24 -0500
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net [79.137.60.226])
 by mo536.mail-out.ovh.net (Postfix) with ESMTPS id 4jq7wy5thBz8C9C;
 Wed, 16 Dec 2026 09:32:18 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net. [127.0.0.1])
 by director6.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <jamin_lin@aspeedtech.com>; Wed, 16 Dec 2026 09:32:18 +0000 (UTC)
Received: from mta3.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.58.168])
 by director6.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jq7wy2dlrz45py; Wed, 16 Dec 2026 09:32:18 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.4])
 (Authenticated sender: clg@kaod.org)
 by mta3.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 0C7FE12E4470;
 Wed, 16 Dec 2026 09:32:18 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-103G005d4b216b8-68ca-43ca-9992-07b1685dc780,
 DB545A07BDB28B900FB8AB683097910688869C85) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.66.77.115
Message-ID: <02fefa02-ffc3-45fb-8ccf-76ff88d4dbf2@kaod.org>
Date: Wed, 16 Dec 2026 10:32:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] Add the AST2700 PCIe EHCI
To: Jamin Lin <jamin_lin@aspeedtech.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Kane Chen <kane_chen@aspeedtech.com>,
 "open list:ARM TCG CPUs" <qemu-arm@nongnu.org>,
 "open list:All patches CC here" <qemu-devel@nongnu.org>
Cc: Troy Lee <troy_lee@aspeedtech.com>
References: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261207035648.3758449-1-jamin_lin@aspeedtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 6530782410979192047
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFhj11/tyS/DQxPLi1H12cZ9XOwFgqfeb9gAwqyuqFsmGjHX2waUOj7l5IRM1tZTfQO1EIwTScfLIHC8xVD5yf7LwG6z2yW4AWfq06tDM0YNo0hc9GH700rmeKYyIxoI4CYI2IQ2qsBSYLv+40hQCtCV0LY1LeHM6XLO33nxQNArsl/bbHYMLkuDM/AAjFF6P0+nfGq9CRzWP2oa6ntSF4p+vT7D7cCF6Qz6aXW942A/wf2sGFP4lg2pW84MboF49qFZo9w9QW5eauRQckx/p0dAE7HQAWMd21Jrlb7GShUd9pOl7d8j0t933PQnvN5Mm5aAdEc7ie4yoqHYZVbm4RkHzlVvG7ihCEPqXV9asaqgurmk634dFQCyE8UV173js6v7rTZagsDTJuuPEarL6QHK+/MNxyuhArqKPEyhL2VxkiLTJwdtA7yGRfMSNYd9VQKF0ZcmYWrt+uOjJAyTQkzqkYy8hrsNwP/8GcPzgXPkqqof/sptG9ojP2EnLFAG9p2ciCBdJHnfOwM492zaV9RPbqOfttrZxhnvysrhvKv0/RcQeZEVzVUZ5frb0Og1O87kYPy1FHMLYW3biHarZ4I7XePdxuYsWQVRkNfexbzwKhGAd1g5X36Z1GpgO5BMikiioeGVcEekrz9eiEdIZb0mkK9ZUqD9/EnYC1x8cbB+A
DKIM-Signature: a=rsa-sha256; bh=F0+tLgljKXRS3yycydEeiTMj+PDCujVYqYycM6ShznA=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1797413539; v=1;
 b=GWSnNUtDumXW1BqsObbTKoAiT68cWTh3mXpPiFvehCPwLUJWUOOHqFQ4txBY054swmzya8QZ
 XKEUHwXKeR9ZsIBUekUIPj0ZTR6Sr4N6bwmIweuU88QBPYroApzQ5eKB4Vt1MzPvdWBwtgYrXzV
 wqhxIHX6aX1+YrrgUx1mGTdox6voIkTyh1JKUHPOu/+yDiD6G7sJklGKB3ftlcZCm8mzD3GTXkP
 nPBkxYN2+phLFjDSZOhn6E7I4D+QEzzYXeQQgt1zg4VFEen7Cyg1UYap1cBASki8P4A9E3vP5DS
 CS+Hygjhno56CWLEWcshWXG9diJmIondmi1d5zwqwqg1A==
Received-SPF: pass client-ip=51.210.91.19; envelope-from=clg@kaod.org;
 helo=smtpout10.mo536.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 04:56, Jamin Lin wrote:
> v1
>   1. fixes lost INTx interrupts in the ASPEED PCIe RC
>   2. converts hcd-ehci-pci.c to DEFINE_TYPES.
>   3. adds the AST2700 PCIe EHCI.
> 
> v2
>   1. Add a new USB_EHCI_PCI_ASPEED config
>   2. mask the INTx bits and check MSI_EN when computing the RC interrupt line.
>   
> Jamin Lin (3):
>    hw/pci-host/aspeed_pcie: Fix lost INTx interrupts
>    hw/usb/hcd-ehci-pci: Use DEFINE_TYPES
>    hw/usb/hcd-ehci-pci-aspeed: Add the AST2700 PCIe EHCI
> 
>   include/hw/pci-host/aspeed_pcie.h |   3 +
>   hw/pci-host/aspeed_pcie.c         |  63 +++++++++++-----
>   hw/usb/hcd-ehci-pci-aspeed.c      | 118 ++++++++++++++++++++++++++++++
>   hw/usb/hcd-ehci-pci.c             |  99 ++++++++++++-------------
>   hw/arm/Kconfig                    |   1 +
>   hw/pci-host/trace-events          |   6 +-
>   hw/usb/Kconfig                    |   4 +
>   hw/usb/meson.build                |   1 +
>   8 files changed, 225 insertions(+), 70 deletions(-)
>   create mode 100644 hw/usb/hcd-ehci-pci-aspeed.c
> 

Applied to aspeed-next.

Thanks,

C.


