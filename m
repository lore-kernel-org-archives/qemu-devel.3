Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD104606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=exdpfHXP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9wn4sue
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdaGS-0007wO-Gc; Tue, 15 Dec 2026 16:40:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdaGQ-0007w6-Vq
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:40:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdaGP-000162-0h
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:40:50 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHUEZ3169041
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:40:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=XlM2ieHkm7EBHeCjxBtwe8
 pRbV+4kXoo1uEa4rP8jH8=; b=exdpfHXPqTfpboVVnOFVufdn8lyTCSymjjosnc
 e0q8UYGPS5kNXyxlx+g0twAJPi++PmF7eV6COO28fLUdfF1H36Ek0lCQJL2XuQu4
 dslO+7+eNIVc+IQHIoAvednr4mTjvA8vQhpWigXxIIlBv5igXWgLN33QWPTdPc9t
 bS0UBdiCBZP82tQYZTX/dqi7hjnIKA3GKjPcSW8P3nU/sJSNMQci64s9OGg1k+g0
 qip8qlzMdp/UHX/Lf7YvEVJL8FgMdk1vki6fuxRmfxeL4TqEnkbVMlXp/TqDu78F
 e5LSzsk5Rp1PRo0SE+i+fbounYn9uiIQi998J29RAfA5nM4A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy9s4r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:40:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94b075c37beso213173485a.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797370846; x=1797975646; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XlM2ieHkm7EBHeCjxBtwe8pRbV+4kXoo1uEa4rP8jH8=;
 b=E9wn4sueFVBIKlaT2PVAZy/vqR/R9mRuN4RvJHndWe8Qtabnj1GanfADMVuiRO00Vg
 l+iT66NtQu8V8JvL5P27AVf0osyAdI9WMNZIOU4pO4zrMbcPp1o8zuaJgB75NN+XaXzJ
 /4xWpHxbqKN8ayHs4Hc5+MhwMTdZbCxlLwf7coO9Z6SyPCEEbB51iYBxJpQTP6S0WidI
 yOZOmJonAskVY1RyTexzTwh8/ih+TyG13OsZUZZYXkm6OAP2xbnEhHUS4qvz+TmgX+sk
 Yez3t1HaJrS3ATtf/nMIImE5y48/IPof/OXYeRYeJRc/nOy7yp/HjvJbrhbrSBpcDagW
 3h7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797370846; x=1797975646;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XlM2ieHkm7EBHeCjxBtwe8pRbV+4kXoo1uEa4rP8jH8=;
 b=CBKEdJwDnr/NuyWh7U3iK0re7TS2jLbfmtnwXvTf4U2MjEN6ebukKxheHNc0SBdn7z
 gDd5+HjhwMbcH3NhhhByt8bDnyZAnjCm1sObzJLt4enBLM6uEt/VG7M44lLfTNTyH7Ou
 QKAINdrNkLfeQE1YPR5Dt1NF1jGfuZjwW4IFN+UFBJL4R9b6FVB1FnEfCK0CsZhwoqHb
 NC3mv/ef+XMmuzVg9vKx6g4JUjMUcD2HfZgUAzKDkQWp3l1/6Sf1287Ft4TvBNEdrODA
 8RNQDi+3A91TN13zgT2e8nH9CfcZEGZqQIljkIX+8WZ/Ky3U1fjM2VFM7VWXec2I5ekt
 znfg==
X-Gm-Message-State: AB4q+uFJFk3FI3D54CX1z65Y+bJ8uEh6r6SJKAGrJ9WfU4XZul5V0iGv
 ubXFEJrW1bFiyRb3iJyBOc92wrqV7Q4Uux3E3EHg5NmGGFDMRZzBdiosM5s+SLVEGIjVb7DrN2W
 2XtUJ5k5hE4XMarLVYnzvY05bWBSOZtzJ3LSUNc/swWGVgvGqZZCsp8ywfTY7GkHvR1P8
X-Gm-Gg: AZFdTZcFaTYb2AA4a99D4RP3TljBPmvolEhaUpzBY+onp2PT0pM4MVLGzYF3FwsO6ox
 PnmBmM7Yz5pPLUMT5VW30BC5eR2q2DxruUmQvQhAER/mobrYM4YxrNYkBwA2km5Lf8hk41I037j
 7Zqw0UqPGeLEHgn+Gx2mvNlaE7Ybvw60FPJJk/nV4sovHPaUa9Oxs2rahHVv7Z0GKx+c/kpW3pU
 btZGO4LF8XmKRkmIJcy20SZ2WyoOyEeytnSgJ3yEjv4bDydV2IhgYM+A7yi3KgXBrNsbIIpPyhQ
 qtsvUe/TvVT6QDEXRA7qCk8V6jQyKprGINtVtE1DpDbH568PdLQHWyqw7UnYxMRdHezL0uZKHFX
 epurAVVfxSuga1CF2wZeGAt4zKJQtRw68ua8yySVyZIiqSk8JUIFfA4PLb7ZNwGzeyJK2M1Qrtd
 rMCHXg4/0dfqz+H27jcpFknD2T
X-Received: by 2002:a05:620a:c44:b0:94a:7665:6ea3 with SMTP id
 af79cd13be357-94d483bdec9mr95134785a.48.1797370846394; 
 Tue, 15 Dec 2026 13:40:46 -0800 (PST)
X-Received: by 2002:a05:620a:c44:b0:94a:7665:6ea3 with SMTP id
 af79cd13be357-94d483bdec9mr95128585a.48.1797370845805; 
 Tue, 15 Dec 2026 13:40:45 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm1051519f8f.21.2026.12.15.13.40.44
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 13:40:45 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/2] hw/pci-host/pnv: Fix a pair of invalid CLI uses
Date: Tue, 15 Dec 2026 22:40:41 +0100
Message-ID: <20261215214043.72103-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21b3df cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=IW53H2BFlKxnva6x7nIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: L5AeDMt6B2JQLyzpeCIDpZaaqOBhIGNH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NiBTYWx0ZWRfX7f4KraWsuyBI
 9J5MXbF5vuvaPoVXxNMvCS4aVzzL7mfhHA77gLhOI//s+cSe324eogP+SyqvVwr8lY6x8NcYMRL
 dD6VrOZaVWtaMhVVIwr7LXq6a8Utmo75zOANlLLTJ04PaZxmaEZ/ulJwXhD7F8KnN4TnvNdd8GE
 fJzZZTvA5vgzQaOisBSH1V8AQlWjCZXfABe3N1a4RsnWN1wOqty4w/nYf6e0H/s57MW8HeBEGim
 FJQgWIiOaWS3sXs7ldGqBaEgmw0Q3ywlwUKCq9I0tCN0DJnx1NrSdDmh/q3v5VRYIKK41K6Ikqk
 LGHCi6S2KR4dzPxsX15eAkn35gI+WXcXMe4A2rnOmoKSOe5E9DkrAMdk4o0tQTkkqoCRD8hF7Dq
 uT9bmuaTMdw1UzkIQz0yQxTJZXkjybGMY9opQ3RNyhkLL6m78K2TJwH3iFE5LujVrKsmfdJi51I
 QvfDIhLbJ28qm0b9S/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NiBTYWx0ZWRfX4r0PJ6HWdc2j
 GEaqVqZR2wG8Wn2C3+KaRQM+3iQITSBzVpb7vOEvDNypHXV7wIOBN3vNqYvxF2R66g0z/ruztTh
 yrwyp8LxCTQaYAwhLqRsb1DpZZd3XpY=
X-Proofpoint-GUID: L5AeDMt6B2JQLyzpeCIDpZaaqOBhIGNH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150086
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for the following command lines:

  $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=6
  ERROR:../hw/pci-host/pnv_phb.c:132:pnv_phb_realize:
  code should not be reached

  $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=4
  include/hw/ppc/pnv_chip.h:78:PNV9_CHIP: Object 0x128470000 is not an instance of type pnv9-chip
  Abort trap: 6

Philippe Mathieu-Daudé (2):
  hw/pci-host/pnv: Reject an invalid PHB version
  hw/pci-host/pnv: Reject a PHB not matching the machine or chip

 hw/pci-host/pnv_phb.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

-- 
2.55.0


