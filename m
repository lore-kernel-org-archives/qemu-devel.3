Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CA9606A695
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=PpgQgG13
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTuy-0007cQ-TM; Fri, 04 Dec 2026 09:05:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <junhui.liu@pigmoral.tech>)
 id 1xZPbR-0003Pz-TK; Fri, 04 Dec 2026 04:29:18 -0500
Received: from sender5-op-o15.zoho.com ([165.173.182.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <junhui.liu@pigmoral.tech>)
 id 1xZPbP-0004lJ-EX; Fri, 04 Dec 2026 04:29:17 -0500
ARC-Seal: i=1; a=rsa-sha256; t=1796376519; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=j4u99IzoHylmYVZAS53nBqLJBylkX5NAp7nnBkIjb/MeTrQt8bJcND/9gfIkddWrwagyKAAO8l/56Xia7BGyAc0L39yLZHaYfW4O0YjBYV5MPjYe6+nEjJ7nKmq282iTBfChAu3Iok33n4+ixLUNnG8nIRrS3y2vG1YYa/e+GAA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796376519;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=TsO+8XqXqFS/E1MyZev430e7x2jrv6Z99MY3vcqbWiQ=; 
 b=bWjb0TUkVqwio7EhnZK8/fcWV0EwcV6+gdCww9lRq5yKlaMRcoi0hzcneRnIxEf0DjL3FzIkUPaqHmhre58EEM4iMM7bRD2EcaEJBB07j2H4O8YJ+OD7P+F6kgcuNmcoTg4bEvxn9SC4M8C/FEuCl9XJgeC1OviYYvvNRSz2U9c=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=pigmoral.tech;
 spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
 dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256;
 b=PpgQgG13X0FmhYAlEdZ3FQN4nnhDVt55Rdu3GzQLpSpJ15kGbxGdsL3KNA1qqr1JBOH/2QAx2HrxT6K/U6eSEt4q8X/GqHH2bZ0INbmm8sUg6UDEWW17oF/JWOrHA+fIQPbfwawpcgaIcb+PPO5WLJBr9qU5zluzXM8fFdCozGQ=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=TsO+8XqXqFS/E1MyZev430e7x2jrv6Z99MY3vcqbWiQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796376516330460.51914946337206; 
 Fri, 4 Dec 2026 01:28:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 17:28:29 +0800
Message-Id: <DNBUBRQPFITP.A72LJV6DRZ92@pigmoral.tech>
Cc: "Palmer Dabbelt" <palmer@dabbelt.com>, "Alistair Francis"
 <alistair.francis@wdc.com>, "Weiwei Li" <liwei1518@gmail.com>, "Daniel
 Henrique Barboza" <daniel.barboza@oss.qualcomm.com>, "Liu Zhiwei"
 <zhiwei_liu@linux.alibaba.com>, "Chao Liu" <chao.liu@processmission.com>,
 <qemu-riscv@nongnu.org>, "Jeuk Kim" <jeuk20.kim@samsung.com>, "Alistair
 Francis" <alistair@alistair23.me>, "Paolo Bonzini" <pbonzini@redhat.com>,
 "Pierrick Bouvier" <pierrick.bouvier@oss.qualcomm.com>, <mps@arvanta.net>,
 <tgamblin@baylibre.com>, <w1355457260@gmail.com>,
 <qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org>
Subject: Re: [PATCH v2 1/9] target/riscv: Add Spacemit X100 CPU type
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Anirudh Srinivasan" <asrinivasan@oss.tenstorrent.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-1-462c078463e9@oss.tenstorrent.com>
In-Reply-To: <20261129-spacemit_k3-v2-1-462c078463e9@oss.tenstorrent.com>
X-ZohoMailClient: External
Received-SPF: pass client-ip=165.173.182.15;
 envelope-from=junhui.liu@pigmoral.tech; helo=sender5-op-o15.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 04 Dec 2026 09:05:38 -0500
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anirudh,

Thanks for your work.

On Mon Nov 30, 2026 at 1:09 AM CST, Anirudh Srinivasan wrote:
> Adds a CPU definition for the X100 cores present in the Spacemit K3 SoC.
> The CPU definition is based on information from datasheet[1] and Linux
> device tree. The custom CSRs are based on what the Spacemit K3 bootrom,
> U-Boot SPL and OpenSBI write to during the boot process.
>
> [1] https://github.com/spacemit-com/docs-chip/tree/main/en/key_stone/k3
>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

[...]

> +
> +        /* ISA extensions */
> +        .cfg.mmu =3D true,
> +        .cfg.vlenb =3D 256 >> 3,
> +        .cfg.elen =3D 64,
> +        .cfg.pmp =3D true,
> +        .cfg.pmp_regions =3D 16,
> +        .cfg.cbom_blocksize =3D 64,
> +        .cfg.cbop_blocksize =3D 64,
> +        .cfg.cboz_blocksize =3D 64,
> +        .cfg.ext_zic64b =3D true,
> +        .cfg.ext_zicbom =3D true,
> +        .cfg.ext_zicbop =3D true,
> +        .cfg.ext_zicboz =3D true,
> +        .cfg.ext_zicntr =3D true,
> +        .cfg.ext_zicond =3D true,
> +        .cfg.ext_zicsr =3D true,
> +        .cfg.ext_zifencei =3D true,
> +        .cfg.ext_zihintntl =3D true,
> +        .cfg.ext_zihintpause =3D true,
> +        .cfg.ext_zihpm =3D true,
> +        .cfg.ext_zimop =3D true,
> +        .cfg.ext_zawrs =3D true,
> +        .cfg.ext_zfa =3D true,
> +        .cfg.ext_zfbfmin =3D true,
> +        .cfg.ext_zfh =3D true,
> +        .cfg.ext_zfhmin =3D true,
> +        .cfg.ext_zcb =3D true,
> +        .cfg.ext_zcmop =3D true,
> +        .cfg.ext_zba =3D true,
> +        .cfg.ext_zbb =3D true,
> +        .cfg.ext_zbc =3D true,
> +        .cfg.ext_zbs =3D true,
> +        .cfg.ext_zkt =3D true,
> +        .cfg.ext_zvbb =3D true,
> +        .cfg.ext_zvbc =3D true,
> +        .cfg.ext_zvfbfmin =3D true,
> +        .cfg.ext_zvfbfwma =3D true,
> +        .cfg.ext_zvfh =3D true,
> +        .cfg.ext_zvfhmin =3D true,
> +        .cfg.ext_zvkb =3D true,
> +        .cfg.ext_zvkg =3D true,
> +        .cfg.ext_zvkn =3D true,
> +        .cfg.ext_zvknc =3D true,
> +        .cfg.ext_zvkned =3D true,
> +        .cfg.ext_zvkng =3D true,
> +        .cfg.ext_zvknha =3D true,
> +        .cfg.ext_zvknhb =3D true,
> +        .cfg.ext_zvks =3D true,
> +        .cfg.ext_zvksc =3D true,
> +        .cfg.ext_zvksed =3D true,
> +        .cfg.ext_zvksg =3D true,
> +        .cfg.ext_zvksh =3D true,
> +        .cfg.ext_zvkt =3D true,
> +        .cfg.ext_smaia =3D true,
> +        .cfg.ext_smcntrpmf =3D true,
> +        .cfg.ext_smstateen =3D true,
> +        .cfg.ext_ssaia =3D true,
> +        .cfg.ext_sscofpmf =3D true,
> +        .cfg.ext_sstc =3D true,
> +        .cfg.ext_svinval =3D true,
> +        .cfg.ext_svnapot =3D true,
> +        .cfg.ext_svpbmt =3D true,

While testing U-Boot SPL with this series, I encountered a Load address
misaligned exception when reading the DDR PHY firmware with lhu. The
same binary runs successfully on K3 hardware. Enabling ext_zicclsm
resolves the issue in QEMU. I think Zicclsm should be enabled here.

Comparing this list with the K3 DTS in upstream kernel, ssnpm and svade
also appear to be missing.

--=20
Best regards,
Junhui Liu


