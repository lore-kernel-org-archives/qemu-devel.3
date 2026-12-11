Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB56606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmmozQT2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O83MGX8E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboBt-0008Tj-Rb; Thu, 10 Dec 2026 19:08:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboBo-0008SX-Nc
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:08:47 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboBm-0005sB-UN
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:08:44 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAJXALD3227372
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:08:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VgK4aFAYjqbex6VH5xAIV42ZqM9cUguV0CmzLxilRdw=; b=YmmozQT2TTB38PRK
 GXBw4hiXghTFYNzLSSLZhqKVJ2HdgJiWrOgLsEdXBWtLx3pQzE+Hjbe/ZVx7KAjo
 ZChScDSKJodS5Pn4OnSE2GsFvotkhfUcTpWHP9B6OBWk6+MVHPIvzqukJGp5STrX
 hltffcOr3xdefFWsxzum8Pg5VfhHEYGuRP92etRJuT28/MTWaD5NU8Kleueg/vRW
 TyxXfH67d6I4r49bae4WHPw3Am/WLBSsmWIkBfHkHrUxRHhuVqheIV4xEHBd/9fg
 Y6GiPuWV2mlIergbqtnqk6Vcptr4hVG8aL9SBuFYjUkXTp+BDRV4M0sL/2diSMK+
 Jt2QfQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxgam93-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:08:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d2bde4c78so4561561cf.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796947721; x=1797552521; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VgK4aFAYjqbex6VH5xAIV42ZqM9cUguV0CmzLxilRdw=;
 b=O83MGX8EphTmwoIW58cX6+43QlukcYx7XbqDQxgZ8jg1KnZj/ZAr0M0YCxfVYHBVfU
 SCh3xNKZt79rDh2JMiKGAPEygWU9T4h4Vdl2PO0a7zngDUHeIOYogNupQBuJK/HxV9Ql
 gF2k0wq0KEN/DbROMHDOh1EBLu+yvqsRpXuUprxjPaRACfYlo6P6RAScxlYi4ti+5Yqa
 4PQKbcvPyvSWdy59KOUX0LmOQ20Xsu8DzeadqqTvMQuFpFgDN6AMEi3WlSBG79Gk2LGM
 NbEYbUz9PmsPgk26lJzcxuay1mYoNVHVQAMeBXV04YaWus04P+QXqR6Ys0lTMfCHYdAj
 cbEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947721; x=1797552521;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VgK4aFAYjqbex6VH5xAIV42ZqM9cUguV0CmzLxilRdw=;
 b=qPY4rvqOhpjJQilhUB8WQbDel3NPH2ORL+3OEsBUcwiw3rtoTPCmzzMeu4yFLRB2aG
 jx5fTh9ZmJt0d1meDx2vsG1Jsx7d8AxD8J4y3IegoztZCYceKeqhWts3i5LCojcMb4Kq
 srtRqmd5gD4hf1OvcnDo2lfE6turUxIBAFQlU/wckxsrH60hMokVrD04ConLAdcjZHVp
 PD40OLO8rPGOfl8EZD/8nbXqKi9szPyETszRNz1rDDyYsm2jOSHk2fvTtlVLaxBmtL9Q
 su0oRyU/xHplxLyU1wigkhHQCI27Ka7fNGHEeczCPbcpC5PWbGKrN/fVmBuf2O+xPXMK
 D27g==
X-Gm-Message-State: APuU4Z80zr/bYueVOIiBvZWPyHThU0LoxmmxDlA7iTegAkgfZngOnKxt
 2JrPmXAYsPVFWnAMYmNktdGqd1fjFz4BJh+aDpIbmn2arxYRzusvSxCozXQ7HCs2jNyl5rW+gGO
 h1C9I7JwGp90+jhodqXU+Cs7yP9TdW9fTgRKSlDn32lryDPbR1JBEDD09zrOHE3h8PrQT
X-Gm-Gg: AZFdTZfjzTcRgowSn2OXyDVGqaLeNQXimRJbZ+gxtoTFhUekV/BvDe7BmjTjefCJEKi
 1m4rP88v1yC57n+Bl10egfojUfvCOD5D73Wag+uRndYq6zO5HTK9M2lPtLST5tNlDb2v7RIapvK
 60/nlB5UGBxYH08ZpooxuTefFe5yp7I7BoYaHhlST5J9A2y4dsnLwQrbzTT3SzwuN1YR0nF3xJT
 U2OsJr8KDL1yodng2NHuP7J1eCal7dvthy2pB16y3eYeA2tfq3wAR96Y3te/6XKCPLqWCjfN1fK
 /JxLh21cEhIpIXc+CVPINeHVVZtX5mvybIUcsOEwIm2+lUKoS+84wjnchlh/4GbXW3obzTBxQ9Z
 tzQ9wiKDGfNPg3c6TkvK6suZgDjzlY7gU/HEtp5H+Odq9Ti5/kjjAdp3Lm3Vc6k294YroPNwUYo
 lSdbdyy1y4H0DzRmysbqopFEBM
X-Received: by 2002:ac8:5fc8:0:b0:55d:3764:8793 with SMTP id
 d75a77b69052e-55e991f6422mr20128941cf.47.1796947719671; 
 Thu, 10 Dec 2026 16:08:39 -0800 (PST)
X-Received: by 2002:ac8:5fc8:0:b0:55d:3764:8793 with SMTP id
 d75a77b69052e-55e991f6422mr20128671cf.47.1796947719273; 
 Thu, 10 Dec 2026 16:08:39 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b1c6csm1589647f8f.14.2026.12.10.16.08.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 16:08:38 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bernhard Beschow <shentey@gmail.com>,
 Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 1/6] tests/functional: Add 7z format to archive_extract()
Date: Fri, 11 Dec 2026 01:08:24 +0100
Message-ID: <20261211000829.3396-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211000829.3396-1-philmd@oss.qualcomm.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXyeFHksYNrJ+5
 FoxK00Pc73BdrVRaqAAQjahHGQLVk7VVh8n8xbEZfSWXs9R1TxXI2NMN8Y6deLWgt0WgVrTGvLy
 M6YAYA2el4soHP0S9XOOuk8jfLQ3e05RSb452mzzf2aXVhIAjLj4rQvE0FlCb9TtSbGyGEk58Zt
 F1yJtwzkQGfZ56UZ5GMVQ5AKHq6YagysLwyHBxvB3Wq2/4TEt07M5fXb/UfjsdwcGEzXLUEtZ4b
 w9HddGprFxFVZZD3HtDY+ABW7Y7je5x/q8vn/NMSsN+aKhX1VZNBi7ezMr+8wp9MUiv4vzNQAsK
 p61JFbR/qUtfzj6L9g045EwBbAoRxll1fcGPTaXsIDQislTc2ALlHPZSzVb8urxIYWCp1SG/nEp
 siAWAc4wP3qEqjMfb086FdlcVMdkmwamkVnGE2eSHs3/ddOcWDInBQ1mIss/mJE0STdL/sUP8XA
 mQoYDtcKv+46zGsFk5Q==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1b3f09 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=LOmC0O4UXaxP7TYl1TUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: d0Li_qW5JdN8UXl0Ovulz3jx3k1BJfRf
X-Proofpoint-GUID: d0Li_qW5JdN8UXl0Ovulz3jx3k1BJfRf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX1QUcdEQ/1/Ne
 KROr1jQ6WscOejt+jNsgBefLj1C4fF9938SFCqKJ/BENarTfrQntXkn4mRuM0hoVKafEdSMtPgT
 FSraG1filIq5HuHfHul+hW9fxNN/Uz0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Python's standard library cannot read 7z archives, so extract
them with a 7z, 7za or 7zz host tool. Detect the format from
the .7z suffix.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/functional/qemu_test/archive.py  | 18 ++++++++++++++++++
 tests/functional/qemu_test/testcase.py |  2 +-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/tests/functional/qemu_test/archive.py b/tests/functional/qemu_test/archive.py
index c803fdaf6dca..21c3e0801399 100644
--- a/tests/functional/qemu_test/archive.py
+++ b/tests/functional/qemu_test/archive.py
@@ -14,6 +14,7 @@
 import zipfile
 
 from .asset import Asset
+from .cmd import which
 
 
 def tar_extract(archive, dest_dir, member=None):
@@ -40,6 +41,19 @@ def cpio_extract(archive, output_path):
             stdout=DEVNULL, stderr=DEVNULL)
     os.chdir(cwd)
 
+def find_7z_tool():
+    '''Name of an installed 7z extractor, or None.'''
+    return next((t for t in ('7z', '7za', '7zz') if which(t)), None)
+
+def sevenz_extract(archive, dest_dir, member=None):
+    tool = find_7z_tool()
+    if tool is None:
+        raise Exception("A 7z tool (7z, 7za or 7zz) is needed to extract")
+    cmd = [tool, 'x', '-y', f'-o{dest_dir}', archive]
+    if member:
+        cmd.append(member)
+    check_call(cmd, stdout=DEVNULL)
+
 def zip_extract(archive, dest_dir, member=None):
     with zipfile.ZipFile(archive, 'r') as zf:
         if member:
@@ -86,6 +100,8 @@ def archive_extract(archive, dest_dir, format=None, member=None):
         if member is not None:
             raise Exception("Unable to filter cpio extraction")
         cpio_extract(archive, dest_dir)
+    elif format == "7z":
+        sevenz_extract(archive, dest_dir, member)
     elif format == "deb":
         if type(archive) != str:
             raise Exception("Unable to use file-like object with deb archives")
@@ -109,6 +125,8 @@ def guess_archive_format(archive):
         return "tar"
     elif archive.endswith(".zip"):
         return "zip"
+    elif archive.endswith(".7z"):
+        return "7z"
     elif archive.endswith(".cpio"):
         return "cpio"
     elif archive.endswith(".deb") or archive.endswith(".udeb"):
diff --git a/tests/functional/qemu_test/testcase.py b/tests/functional/qemu_test/testcase.py
index d4aee359517d..1b2c0e15282b 100644
--- a/tests/functional/qemu_test/testcase.py
+++ b/tests/functional/qemu_test/testcase.py
@@ -65,7 +65,7 @@ def uncompress(self, compressed, target=None, format=None):
     def archive_extract(self, archive, format=None, sub_dir=None, member=None):
         '''
         @params archive: filename, Asset, or file-like object to extract
-        @params format: optional archive format (tar, zip, deb, cpio)
+        @params format: optional archive format (tar, zip, deb, cpio, 7z)
         @params sub_dir: optional sub-directory to extract into
         @params member: optional member file to limit extraction to
 
-- 
2.55.0


