Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DE7606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Soq5kaVU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtJq-0002p9-1G; Sun, 29 Nov 2026 23:48:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shraavastib@gmail.com>)
 id 1xXtJo-0002ow-DR
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:48:48 -0500
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shraavastib@gmail.com>)
 id 1xXtJm-0007BK-QM
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:48:48 -0500
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6b8a52db5f9so12088205a12.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 20:48:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796014125; cv=none;
 d=google.com; s=arc-20260327;
 b=bFisoU+cB0s4JKVMyClRy+OBhXYNsW2hz0jEsFIU8mMZ3T8KIWRx/iDo9+XmyK71IZ
 Uw/LfYCQqUb7WojiKJwLOekMkBWRQOuE9O4JRSF/l/xlv6+n4J0v43VAXGCrXVY/7QSl
 G+aCQDRVSTrP03OekuOzDA1C9eErci5dTHKqIEhg48uZRzyZJQzKI/Vrk/6zSs6r7zlo
 wu5pUN8Sx8h+kx+sn9BNy9t5nmM+X64vWihrm6QbgL8ichnZ614tJuQaou+R6tGeifOT
 X/E9imPh5lvhOX7uuHXy78sjhIkD0BPPMtwDoP0igisJ6ZkKkEbsPNrUcsaAF7IKhePY
 vV7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=1MLISaPbxwNetnysaApq/Vh80BGiEBsgGxBMIOhI8ko=;
 fh=ECYj48rbTcLob8ETMuLE5da0k7+bDw/PG2yM2b0Tdf4=;
 b=M7FEj1rq5c0mt2+uQqTNFOfOsdbl8Wv+LRHDtROO6uEKC7nCI9eiOKp5Taj3BhZhLV
 O0ErhtzcAZYXjwjRgtF4h3kCtekTchpS1+W0xXpbwV6v6gFMoky7TYt39rLLk/ca/Qtu
 klrERh9SsaQxtzY2yT9j0wmbVcgViEE3LZPzTRMknMBxlDVaAdC2BChUNtWyH9sXfEei
 +y4fQqZP9U9tk5b4rwYv4w+WRJ49iGi/GXf31pON2gOz1QK3BBNskO57xm95rfl8gHs/
 iubvSqJtKtkQ7lTgOmUqxHuEu0gDmgo5AzyHgj2WPbMPCTUeBVKCtSzySspu5IeYbHqe
 B4yg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796014125; x=1796618925; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1MLISaPbxwNetnysaApq/Vh80BGiEBsgGxBMIOhI8ko=;
 b=Soq5kaVU6T+7AAL17MUxVBiVvlKCn+zME2mCcbDnSyH9eMKu8+XYNuul7LZ4gioNjQ
 A0wsO5KLDf1hkc0p2Zwomk2UlgPn1PF4sOSG6PntG179FjI404qUAI3+wU7LI6DcmSMJ
 bnsP6TDyvFxBrH+GCuag8e0V1LvnB10IIdTUzLoWl42mmuowz0nYj8Z0gJMWoe6NmKsx
 QAqUSDxjikhnAWK06m8CSnP3wqWk0snMm6+IDByQN/c8y2vBqdMNlkyK/EvMsawqQrH1
 lwmJK+te+OWpelRF2vvji79lnJYH/0tTubA4vuub0kTJHUzJpa2LMI4oO4/r+hu6i/8v
 L+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796014125; x=1796618925;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1MLISaPbxwNetnysaApq/Vh80BGiEBsgGxBMIOhI8ko=;
 b=gRmr1eX2zlEDKQ6mNuawsGrb3vS6py692VSIOy7IcUeZe71ySqNviKT2/uk2DJrpUa
 /3ZztUv+y4QA0X4JoPmdNPnyXZBIrYYny14z5fLfG6aQByDWvqgDbz9M8QBmWwd22CFj
 s5tJOL4BgwVIcAzT0RwnGMNbFTKPXQGOakgwS4P3EB8LSVqUJ9ztG80KcjRR3qEZs3UF
 vTpJ4y01JxzNDV6Yw4yzPp6y0CoaCSE3Zm1CuP8nmuPQ38lk8wJOfrQM+erCabqhC7SE
 RroLLkDoGt1wferAGwOlMkOJzPigmPJWFSkGB8Ziw9VLa87SMKfTWCtHhpU8d3Qh4BIC
 3BrQ==
X-Gm-Message-State: APuU4Z+BT5irM31eAow/YTJSepnJWS93AQ/0wjyTNQ7la/aveW+g2Axx
 j+T95EgMy1E5rbW7cO3/hQXarjR0lClrHgTBa4dW6G7FIoAyIEvuFG5VBgPiZNbOfxzj5mdLtfk
 tw3NIPx9UCFTOVrNtxH5ORnbgbUdUH7UX7IBYXxs=
X-Gm-Gg: AZFdTZeEulQYkcXvHtKRInj+K5EiKHWe+0oVXzamccSYOC/zRxUif9SWzYKUR67RIp8
 fCm4l9T+9o/fp/97feALokQkEobf/Qivbty1X2lAvGVavwouvoHyFkKIG9qn82aFPig8X3bBLDe
 gazFeXsWZxDf8Kjh6EZ+wdmqPuuKaLX2I9Jkc2QQFqfTCkI23e7qberFVgM6lkSzen/9tsF8I56
 3jOAMq4XOOedcfz8AHvcf5FQEc2gpvNHGdMeh1L8PhEt6Zu2dLN0KSFtvPByQbSEceKsJMg2CIY
 ADzLvpH4Xvk5Q/yp/VVoeK9s97eo2acsGefguW0bQFi7JdlG/s7UmzEIT/kVKAgE/RS4GC8Vj1r
 H8Tog0819U/xoS2WsHRl8VUqnX1cIcRTBEhnB0Nib7m0zORXf3pyCMjevoABIO08HB0DZRbgGwj
 1g4A4I5/S5G33WUNv/1SjKPVM=
X-Received: by 2002:a17:907:a88f:b0:c46:d493:501a with SMTP id
 a640c23a62f3a-c513a8410d9mr2677558466b.22.1796014124856; Sun, 29 Nov 2026
 20:48:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Shraavasti Bhat <shraavastib@gmail.com>
Date: Sun, 29 Nov 2026 20:48:32 -0800
X-Gm-Features: Aa3M54rrgw_-a6tSz8aMxb6Ly6tQz-M2kxnLYzcfRhuWzztF3Wz2rbzL6eAxcjs
Message-ID: <CAGq_MYmGFn1pRfsMC4p1h4_ek1NnOrBCvPxbE4bex-6YOYwftg@mail.gmail.com>
Subject: hw/pci/pcie_host: making pcie_host_mmcfg_map/unmap() static
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, jsnow@redhat.com
Content-Type: multipart/alternative; boundary="000000000000ec7b420661771fdb"
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=shraavastib@gmail.com; helo=mail-ed1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ec7b420661771fdb
Content-Type: text/plain; charset="UTF-8"

Hi Michael, John, and other qemu maintainers

I'm a new contributor, and want to take one of the "Functions that should
be static" items from the BiteSizedTasks wiki as my first patch.

   - pcie_host_mmcfg_map() and pcie_host_mmcfg_unmap() are listed in the
   wiki and are still exported in include/hw/pci/pcie_host.h.
   - As far as I can tell, their only caller is pcie_host_mmcfg_update() in
   hw/pci/pcie_host.c. q35 and ppc440 go through that wrapper. Git history
   shows no external caller since they were added in 2009.
   - The patch would add "static" to the two definitions and drop their
   prototypes from the header, with no functional change.
   - I will test the patch with a build of all targets, the x86_64 qtests,
   and an "info mtree" comparison on q35. Since 11.2 is in freeze, this would
   be for 12.0.

Could you confirm this is okay to work on and the gitlab issue assignment?

Best,

Shraav

--000000000000ec7b420661771fdb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Michael, John, and other qemu maintainers<div><br></div=
><div>I&#39;m a new contributor, and want to take one of the &quot;Function=
s that should be static&quot; items from the BiteSizedTasks wiki as my firs=
t patch.=C2=A0</div><div><ul><li>pcie_host_mmcfg_map() and pcie_host_mmcfg_=
unmap() are listed in the wiki and are still exported in include/hw/pci/pci=
e_host.h.=C2=A0</li><li>As far as I can tell, their only caller is pcie_hos=
t_mmcfg_update() in hw/pci/pcie_host.c. q35 and ppc440 go through that wrap=
per. Git history shows no external caller since they were added in 2009.=C2=
=A0</li><li>The patch would add &quot;static&quot; to the two definitions a=
nd drop their prototypes from the header, with no functional change.=C2=A0<=
/li><li>I will test the patch with a build of all targets, the x86_64 qtest=
s, and an &quot;info mtree&quot; comparison on q35. Since 11.2 is in freeze=
, this would be for 12.0.=C2=A0</li></ul>Could you confirm this is okay to =
work on and the gitlab issue assignment?<br></div><div><br></div><div>Best,=
</div><div><br></div><div>Shraav</div></div>

--000000000000ec7b420661771fdb--

