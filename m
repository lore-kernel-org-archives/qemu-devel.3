Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B943606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=JkPPJ6O1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbEH7-0008H7-Ke; Wed, 09 Dec 2026 04:47:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <emmanuel.blot@free.fr>)
 id 1xbEH4-0008GU-I0; Wed, 09 Dec 2026 04:47:46 -0500
Received: from smtp6-g21.free.fr ([212.27.42.6])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <emmanuel.blot@free.fr>)
 id 1xbEH2-0006Ec-Gx; Wed, 09 Dec 2026 04:47:46 -0500
Received: from [192.168.25.24] (unknown [31.38.191.99])
 (Authenticated sender: emmanuel.blot@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPSA id D69A978050C;
 Wed,  9 Dec 2026 10:47:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796809659;
 bh=zYTdM9qe8K6De7tW32kYGrFPv1G28adNa/ZgT+Ol7FQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=JkPPJ6O1HTtVJaZypkr63aecxDE9TO7iE5RkkSsKJ1sruA9D1d06/QaKtFKpNJucj
 tu5jyP7z+6ivVDxqNcEKJaEytn2KLFIZv0yxiQ6XkL54R0fM2QOMyOBf5aEX796qBP
 dhBIO2BdEmtiwI0SM9RWgd04JyFG64dT7YROKHitYt/qTIHVs4fAmVUcraCPkTd3TO
 jbAGA+wcefftuoMu/BZoYn+l1vToXlrPPgv/9NW/VCykN2QFCC7ODl/2gC+/BAQTEo
 7SW0KBGuTNMVeBUwUTXUxQmhn0TuZKJaSq8LtliCsa3qJXeklm9UoZwpje+iz9QSzx
 vfX5cgw9bx5Sg==
From: Emmanuel Blot <emmanuel.blot@free.fr>
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 00/27] pca95xx: merge PCA9554/PCA9536 devices
Date: Wed, 09 Dec 2026 10:47:26 +0100
X-Mailer: MailMate (3.0r7028)
Message-ID: <E9EC9F38-3D74-455B-8B1F-91707AB2D2F4@free.fr>
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"; markup=markdown
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
Received-SPF: pass client-ip=212.27.42.6; envelope-from=emmanuel.blot@free.fr;
 helo=smtp6-g21.free.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 8 Dec 2026, at 17:59, Mark Cave-Ayland wrote:

> This series updates the implementation in hw/gpio/pca9552.c to allow su=
pport
> for PCA9554/PCA9536 devices with lower pin counts, and then trivially m=
erges
> these devices into hw/gpio/pca95xx.c. Finally the state, class and file=
names
> are updated to use a pca95xx prefix indicating wider device support wit=
hin
> the file.

I think there is an issue to rename as pca95xx as it is stepping on pca95=
4x devices which are I2C bus muxes, not GPIO extenders of any sort.

I=E2=80=99m not sure what could be the alternate naming though. The pca95=
4x emulation uses a special i2c_mux_ prefix that the other I2C devices do=
 not have, which is a bit weird (historical?).

pca95xx_gpio.c / pca954x_mux.c ?

Emmanuel.

