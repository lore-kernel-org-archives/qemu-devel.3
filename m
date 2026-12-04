Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE5F606A339
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:41:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPnL-0007PX-2c; Fri, 04 Dec 2026 04:41:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andi@complang.tuwien.ac.at>)
 id 1xZPnJ-0007PI-Ae
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:41:33 -0500
Received: from secgw1.intern.tuwien.ac.at ([2001:629:1005:30::71])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andi@complang.tuwien.ac.at>)
 id 1xZPnH-0002p4-0u
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:41:33 -0500
Received: from secure-h6 (kwmta1.intern.tuwien.ac.at [128.130.30.91])
 by secgw1.intern.tuwien.ac.at (8.14.7/8.14.7) with ESMTP id 6B49fOKw030784
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 10:41:24 +0100
Received: from secgw1.intern.tuwien.ac.at ([128.130.30.71])
 by totemomail.intern.tuwien.ac.at (Totemo SMTP Server) with SMTP ID 572
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 09:41:24 +0000 (GMT)
Received: from edge19b.intern.tuwien.ac.at (edge19b.intern.tuwien.ac.at
 [IPv6:2001:629:1005:30::46])
 by secgw1.intern.tuwien.ac.at (8.14.7/8.14.7) with ESMTP id 6B49fN9x030776
 (version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 10:41:23 +0100
Received: from mbx19b.intern.tuwien.ac.at (2001:629:1005:30::82) by
 edge19b.intern.tuwien.ac.at (2001:629:1005:30::46) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:41:23 +0100
Received: from smtpclient.apple (2001:4bc9:b053:db0c:dd97:987d:80d1:6bbc) by
 mbx19b.intern.tuwien.ac.at (2001:629:1005:30::82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:41:23 +0100
From: Andreas Krall <andi@complang.tuwien.ac.at>
Content-Type: multipart/alternative;
 boundary="Apple-Mail=_D5A61928-98BE-4C69-87AC-4807C3218A77"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: [ANNOUNCE] OpenVADL 0.4.0 (QEMU target generator with floating point
 support) 
Message-ID: <C2AB44A5-812D-4BCB-B6F5-01E373E40669@complang.tuwien.ac.at>
Date: Fri, 4 Dec 2026 10:41:02 +0100
To: <qemu-devel@nongnu.org>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
X-ClientProxiedBy: mbx19c.intern.tuwien.ac.at (2001:629:1005:30::83) To
 mbx19b.intern.tuwien.ac.at (2001:629:1005:30::82)
Received-SPF: pass client-ip=2001:629:1005:30::71;
 envelope-from=andi@complang.tuwien.ac.at; helo=secgw1.intern.tuwien.ac.at
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Apple-Mail=_D5A61928-98BE-4C69-87AC-4807C3218A77
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="us-ascii"

We announce the availability of OpenVADL 0.4.0 =
(https://github.com/OpenVADL/openvadl).

OpenVADL now supports the specification of IEEE 32 and 64 bit floating =
point instructions
with a RISC-V D and F extension as show case. A new version of an =
article describing the
Vienna Architecture Description Language (VADL) has been uploaded to =
arXiv:
https://arxiv.org/abs/2402.09087. A thesis describing the front-end of =
the OpenVADL compiler
has been published too: =
https://www.complang.tuwien.ac.at/vadl/papers/FreitagFinal.pdf

Andreas
--=20
andi@complang.tuwien.ac.at <mailto:andi@complang.tuwien.ac.at>      =
Andreas Krall
www.complang.tuwien.ac.at/andi <http://www.complang.tuwien.ac.at/andi>  =
Compilers and Languages, TU Wien
tel: (+431) 58801/18511         Argentinierstr. 8/4/194-5
fax: (+431) 58801/18598         A-1040 Wien    AUSTRIA    EUROPE


--Apple-Mail=_D5A61928-98BE-4C69-87AC-4807C3218A77
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="us-ascii"

<html aria-label=3D"message body"><head><meta http-equiv=3D"content-type" =
content=3D"text/html; charset=3Dus-ascii"></head><body =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;">We announce the availability of OpenVADL =
0.4.0 (<a =
href=3D"https://github.com/OpenVADL/openvadl">https://github.com/OpenVADL/=
openvadl</a>).<div><br></div><div>OpenVADL now supports the =
specification of IEEE 32 and 64 bit floating point =
instructions</div><div>with a RISC-V D and F extension as show case. A =
new version of an article describing the</div><div>Vienna Architecture =
Description Language (VADL) has been uploaded to arXiv:</div><div><a =
href=3D"https://arxiv.org/abs/2402.09087">https://arxiv.org/abs/2402.09087=
</a>. A thesis describing the front-end of the OpenVADL =
compiler</div><div>has been published too:&nbsp;<a =
href=3D"https://www.complang.tuwien.ac.at/vadl/papers/FreitagFinal.pdf">ht=
tps://www.complang.tuwien.ac.at/vadl/papers/FreitagFinal.pdf</a></div><div=
><br></div><div>Andreas</div><div><div dir=3D"auto" =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;"><font face=3D"Menlo">--&nbsp;<br><a =
href=3D"mailto:andi@complang.tuwien.ac.at">andi@complang.tuwien.ac.at</a>&=
nbsp; &nbsp; &nbsp;&nbsp;Andreas Krall<br><a =
href=3D"http://www.complang.tuwien.ac.at/andi">www.complang.tuwien.ac.at/a=
ndi</a>&nbsp;&nbsp;Compilers and Languages, TU Wien<br>tel: (+431) =
58801/18511 &nbsp; &nbsp; &nbsp; =
&nbsp;&nbsp;Argentinierstr.&nbsp;8/4/194-5<br>fax: (+431) 58801/18598 =
&nbsp; &nbsp; &nbsp; &nbsp;&nbsp;A-1040 Wien &nbsp; &nbsp;AUSTRIA &nbsp; =
&nbsp;EUROPE</font></div></div><br></body></html>=

--Apple-Mail=_D5A61928-98BE-4C69-87AC-4807C3218A77--

