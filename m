Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497FA606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=f4manuHG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYiSg-00011J-Ph; Wed, 02 Dec 2026 06:25:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <emmanuel.blot@free.fr>)
 id 1xYiSe-000119-Ci
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:25:20 -0500
Received: from smtp6-g21.free.fr ([2a01:e0c:1:1599::15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <emmanuel.blot@free.fr>)
 id 1xYiSc-00051j-El
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:25:20 -0500
Received: from [192.168.25.24] (unknown [31.38.191.99])
 (Authenticated sender: emmanuel.blot@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPSA id B4BB8780316;
 Wed,  2 Dec 2026 12:25:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796210714;
 bh=DcuoGWP7HKi//6z2+cornhwh99LW7mJM1QqT9R3h4SE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=f4manuHGgg57esFR7vnU0Izxguk1DSWt6sAD90YK1vohJvSPNxQPWYKAzzXoAkKJB
 ESHKp5SecXfJBveTsL0MGb5dcnpuc99KDfUq9BgS73lYogsMdo1Ozh0AxziqGlRBU0
 sykoZURtTzUUqj62GDqfde67e6IBQ4vmDqSeJ5XYmwswLNczckc38a1DCAlAgkkqG+
 SlQBdvxGOqev6oOxOhLaA+gekYaTwR9nE6H+yqG+AHjFA68jrAbuy2gzy+Xw4vHOkI
 i6wm4HFh7VBZp2Snum9xQXTpP3z8AxgokTrRm8mZkNW+La0vhkQH1yJth1c+6G6/5D
 TK4Ss/dVHmosw==
From: Emmanuel Blot <emmanuel.blot@free.fr>
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: QEMU Developers <qemu-devel@nongnu.org>, Glenn Miles <milesg@linux.ibm.com>
Subject: Re: How to run the tests in tests/qtest/pca95*-test.c?
Date: Wed, 02 Dec 2026 12:25:11 +0100
X-Mailer: MailMate (3.0r7028)
Message-ID: <0BE01B87-055A-488F-AA79-04BBAA8A8932@free.fr>
In-Reply-To: <c9bdc876-1e28-4e2a-8f02-76f37746f56a@nutanix.com>
References: <c9bdc876-1e28-4e2a-8f02-76f37746f56a@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; markup=markdown
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
Received-SPF: pass client-ip=2a01:e0c:1:1599::15;
 envelope-from=emmanuel.blot@free.fr; helo=smtp6-g21.free.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2 Dec 2026, at 12:13, Mark Cave-Ayland wrote:

> Can someone point me towards a suitable command line for running the ab=
ove qtests for the PCA95XX devices? I've tried various combinations of ".=
/run meson test" for both ppc64 and aarch64 targets but they never seem t=
o get selected?

Hi Mark,

There might be a more effective way to run them, but this should work:

=2E/configure --target-list=3Darm-softmmu --disable-docs
cd build
ninja qemu-system-arm tests/qtest/dos-test
export QTEST_QEMU_BINARY=3D./qemu-system-arm
for tc in $(./tests/qtest/qos-test -l | grep '/pca95'); do ./tests/qtest/=
qos-test --tap -p "$tc"; done

HTH,
Emmanuel.


