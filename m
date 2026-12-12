Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B9E606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PM9EtPHC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IL+CcuJr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMl-0006C0-53; Sat, 12 Dec 2026 10:50:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMi-0006Aw-6s
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:28 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMg-0005y7-IT
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:27 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58X0g1661814
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MPodSDr83GAH2QEViCBAwWa8c/6kpGK72AXAIJI+0Ww=; b=PM9EtPHCFUggVu5b
 OZgcpXZcuAZLHjhNLA7DWNK2zDEXWYUQE2Kd4VPrgiygf82mD0DfMEVjlpBarN72
 q0xq25NVFp1vZbr8UEk00u/l0wlnxDNNF5LQXoq9t11kLPHVZpK6ID9y6qV3+JIF
 X0xs0CA0BCFJaaXZeQiQhxoiwKIxLPAG+EDW4f5pv6cj5H6tgaTdm+cOWcoAK5k5
 HL1Z01lDvX18emwk1dnSgxgDib/YgJveCgk7mht004SUKsTyntbyiSt0+KPXVbVI
 pM17Y8KL2D7GOw8GA5CGKYsj4zXInv/G4f9W6lfTH4J+nbai4RM2GEIW2vz0ZHSc
 nJhEgA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt90hs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:25 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3869accaac2so1369994eec.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090625; x=1797695425; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MPodSDr83GAH2QEViCBAwWa8c/6kpGK72AXAIJI+0Ww=;
 b=IL+CcuJrS47JxOUDv361nClihVnuF402I7OLvlNQfKyijzNlsY1OVDdARI5gvsbrjH
 UClQwIUiKZliP9Mv0ArD8LfryYlXTfbAsdElU1HtnG1Zfl3gbtr4tc/P6VjGX9TBrfpS
 6WOpw6+iY70uILeKzeSrqOTyAHEnji5DAR5jpdNQQUbUbJyQ2FbdBLAjv6VMbZpvsPmx
 KfEWgnHhj5Un0rR/VxiR3lV9X5NEEhScabXG/XbZt4wO5r/6yuPrBC/U40hcGbyPiE9p
 5/5svjZ+K+CMoJsWja5PRgXKejTGy6R3vflKyOqsmHlIalTZTDg+6a0C1V5jOW6McZ/r
 281w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090625; x=1797695425;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MPodSDr83GAH2QEViCBAwWa8c/6kpGK72AXAIJI+0Ww=;
 b=fFsBrAaDk31ZX/HGY+N4o1YAimFBP7rOCmCvLRMv3mv7SPPHUppwNS5O6byowJk5bI
 D+yrFuYV8MyvWb5mdZYzIa5rdbVXws4T42GvZRjYjOoi0zGqYnAa3xn4ZUBx5wtONO5Z
 FNRB9FOaqwTbeDxhwdgZyvSAM3RZ/nf96Vy7UA5e1M8Iy1n36daEw0XqhJHJzBuSCOKs
 QcWGnvGbXAHVfuWG9O28wnfjKDTueYEC/rc5ComojaKJZJy+AjL5s7gH/61LV9unB46r
 7q5h+fMapq4vS1IBxFIK8kIrKKmg6afP7RkI+yA/eeH8xxbPwy6B3I+S+Z5ufhOGm0xf
 SMMA==
X-Gm-Message-State: AB4q+uE3zSUAtP1V/DxU9cR8/i+8qrvkDMqJiEZuFagzQJJKK9zny+qc
 JMbNzrma7RqdiBa/tfc3cHUancoc315/QLb2uO7A6o/qeJCJvSUHO4aCbOBk4a9RAJX1wyU2tPu
 fmEmC6QCI/sHrh2bKWVZoy8eZ/1y46AwWZF0B3UrEuxCXbtFqEqAS7PViboZvvlk8DA==
X-Gm-Gg: AZFdTZcr5HT5++b0Aoo9BArdt8j0edL4BwD2o7dPBj3PUXYY7fiLfcEPGp2LMhq6KEt
 gOcYrb6g2lbU0zoDxaxyDzTY8H7okLh0nZ/8W7cXywUIgB5JjMQtMXni/7LHO1gwoJf85tsnV4X
 Z1e+HH1H8ssN8V/hRRmJwMHPkvcPGsdRqDrZ3g6o7kKUkJthK/dtqzNsAgW35NY1nyuK1hC0eod
 5tsQVbAUtG37GsanyrQAH7ZubyhAeejBMRlwfDohLust1/O2M3Hg5y1iNpyDaQkwXUx/CGP7FX9
 pFRbmbodRqDsixug+aJjHZdzz6vtXyreuUTtdklKUi5OCBJ1uH2pSMR9s36oyd8P74jEVO7y+P9
 k3vkY/gB5lcvx4kka/Z6Ve4i6WO+4wB+7e/kPUTd5DmQlMJQu2PFxlwJtAvXY/zetDEvYSul9YT
 oZCbcBDjdC8uNknlHih9PA
X-Received: by 2002:a05:693c:65d6:b0:386:a75c:4a78 with SMTP id
 5a478bee46e88-389f48f7ed3mr2100262eec.15.1797090624402; 
 Sat, 12 Dec 2026 07:50:24 -0800 (PST)
X-Received: by 2002:a05:693c:65d6:b0:386:a75c:4a78 with SMTP id
 5a478bee46e88-389f48f7ed3mr2100244eec.15.1797090623896; 
 Sat, 12 Dec 2026 07:50:23 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:22 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>, qemu-stable@nongnu.org
Subject: [PATCH 10/11] target/hexagon: fix vilog2 of a negative qf16 NaN or Inf
Date: Sat, 12 Dec 2026 07:50:05 -0800
Message-Id: <20261212155006.1321281-11-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1d6d41 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=qNCUQOJmTCNot0dazrMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX7wOSJawuH0TD
 BNXYN31q5qOSzs21UJj7v+M2GX3TzsWygd6zC0UkwHjQSKH5ZqWHGT1f8fdGAnKdgRNg+v0LMUz
 XohAthrfr8fb/FEKCUCi7QdFYDM3kTb9BvC9NylFquLSj4VI0OGaLTftiVNNhh2UIhOoKOkyyKX
 ZsULvO2vfsR8MxoiAnq+nkNRQaX/IHJaj31WGz+82OnNuaOfTikMAS67V6BKI4VreM4UJ9cnlvb
 FEAveXX8XpKPBcosozk3FuvMGoYNiB0kHpxJTu3IxlwBzCxEFeKuQ49TZi6kkDh0q7YVgwzbk5F
 7SVNyls+8T+1HkWyAfiRv8s2RZULwmNQZbUsUQsJ9MHxfym5+dEoxaVVsamCl/TShaAYBWNNrn3
 7/nrBwy8RAHrba9V5mtlRs04iFJo1E6nycnekEgtRmDTxR749jvh/jg9dFVZ4L0DISpOgDOeBWk
 CZ90EC8OKAmGsS45ong==
X-Proofpoint-ORIG-GUID: ezoxrQlZOjZCtNNuBhQ5koHeSapwEjc_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX7jy8jz3JPmTm
 aGgX9DWivHZSRlh5MOsjVzvOngJFoe4CybJFpYZPfConInSNXSDEJc3Pj65SF3RKSdXdCYzm8Kx
 Ge1iPGkCkny1iG/33JmbgMc2nA9JdEY=
X-Proofpoint-GUID: ezoxrQlZOjZCtNNuBhQ5koHeSapwEjc_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120062
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

cWZfdmlsb2cyKCkgZ290IHRoZSBxZjE2IHZhbHVlIHNpZ24gZXh0ZW5kZWQsIHNvIGEgbmVnYXRp
dmUgTmFOIG9yCmluZmluaXR5IHdhcyB0YWtlbiBhcyBhbiBvcmRpbmFyeSBudW1iZXIuICBVc2Ug
aXRzIDE2IGJpdHMuCgpGaXhlczogMjYzM2RhMWUxMjdmICgidGFyZ2V0L2hleGFnb246IGFkZCB0
aGUgUUZsb2F0IGxvZ2ljIikKQ2M6IHFlbXUtc3RhYmxlQG5vbmdudS5vcmcKU2lnbmVkLW9mZi1i
eTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9o
ZXhhZ29uL21tdmVjL2h2eF9xZmxvYXQuYyB8ICAyICstCiB0ZXN0cy90Y2cvaGV4YWdvbi9xZmxv
YXRfdjgxLmMgICAgfCA0MiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAyIGZpbGVz
IGNoYW5nZWQsIDQzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS90
YXJnZXQvaGV4YWdvbi9tbXZlYy9odnhfcWZsb2F0LmMgYi90YXJnZXQvaGV4YWdvbi9tbXZlYy9o
dnhfcWZsb2F0LmMKaW5kZXggZjg2NWM0ZTgxZGUuLjM4ZGUyNWI0Y2ViIDEwMDY0NAotLS0gYS90
YXJnZXQvaGV4YWdvbi9tbXZlYy9odnhfcWZsb2F0LmMKKysrIGIvdGFyZ2V0L2hleGFnb24vbW12
ZWMvaHZ4X3FmbG9hdC5jCkBAIC02MzksNyArNjM5LDcgQEAgaW50IHFmX3ZpbG9nMihmX3R5cGUg
dHlwZSwgdWludDMyX3QgYSwgdWludDhfdCBhX2V4dCkKICAgICAgICAgcmV0dXJuIHAuY2xzID09
IGZsb2F0X2NsYXNzX3plcm8gPyBRRjMyX0lMT0cyX1pFUk9fRVhQIDogcC5leHA7CiAgICAgfQog
ICAgIGlmICh0eXBlID09IEVYVFFGMTYpIHsKLSAgICAgICAgdWludDMyX3QgcmF3ID0gKGEgPDwg
NCkgfCAoYV9leHQgJiBFWFQxNl9CSVRNQVNLKTsKKyAgICAgICAgdWludDMyX3QgcmF3ID0gKChh
ICYgMHhmZmZmKSA8PCA0KSB8IChhX2V4dCAmIEVYVDE2X0JJVE1BU0spOwogICAgICAgICBGbG9h
dFBhcnRzNjQgcDsKIAogICAgICAgICBpZiAoaXNfZXh0cWYxNl9uYW4ocmF3KSkgewpkaWZmIC0t
Z2l0IGEvdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4MS5jIGIvdGVzdHMvdGNnL2hleGFnb24v
cWZsb2F0X3Y4MS5jCmluZGV4IDNhNjZhYzZlOTVhLi5iNmM4YTJlMDRhOCAxMDA2NDQKLS0tIGEv
dGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4MS5jCisrKyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3Fm
bG9hdF92ODEuYwpAQCAtOTUsNiArOTUsNDcgQEAgc3RhdGljIHZvaWQgdGVzdF9xZjMyKHZvaWQp
CiAgICAgY2hlY2tfb3V0cHV0X3coX19MSU5FX18sIDMpOwogfQogCisvKgorICogVGhlIGV4cG9u
ZW50IG9mIHRoZSBOYU5zIGFuZCBpbmZpbml0aWVzIG9mIHFmMTY6IGEgbmVnYXRpdmUgb25lIGlz
IGEgcWYxNgorICogdmFsdWUgd2l0aCB0aGUgc2lnbiBiaXQgc2V0LCB3aGljaCBtdXN0IG5vdCBi
ZSBleHRlbmRlZCB0byBtb3JlIHRoYW4gMTYgYml0cy4KKyAqLworc3RhdGljIHZvaWQgdGVzdF9x
ZjE2X2lsb2cyX25hbl9pbmYodm9pZCkKK3sKKyAgICBhc20gdm9sYXRpbGUoCisgICAgICAgICJy
MCA9ICMwXG4iCisgICAgICAgICJ2MiA9IHZzcGxhdChyMClcbiIKKyAgICAgICAgInIwID0gIzB4
ZmMwMGZjMDBcbiIKKyAgICAgICAgInYxID0gdnNwbGF0KHIwKVxuIgorICAgICAgICAidjAucWYx
NiA9IHZhZGQodjEuaGYsIHYyLmhmKVxuIgorICAgICAgICAidjMudyA9IHZpbG9nMih2MC5xZjE2
KVxuIgorICAgICAgICAicjAgPSAjMHhmZTAwZmUwMFxuIgorICAgICAgICAidjEgPSB2c3BsYXQo
cjApXG4iCisgICAgICAgICJ2MC5xZjE2ID0gdmFkZCh2MS5oZiwgdjIuaGYpXG4iCisgICAgICAg
ICJ2NC53ID0gdmlsb2cyKHYwLnFmMTYpXG4iCisgICAgICAgICJyMCA9ICMweDdjMDA3YzAwXG4i
CisgICAgICAgICJ2MSA9IHZzcGxhdChyMClcbiIKKyAgICAgICAgInYwLnFmMTYgPSB2YWRkKHYx
LmhmLCB2Mi5oZilcbiIKKyAgICAgICAgInY1LncgPSB2aWxvZzIodjAucWYxNilcbiIKKyAgICAg
ICAgInIwID0gIzB4N2UwMDdlMDBcbiIKKyAgICAgICAgInYxID0gdnNwbGF0KHIwKVxuIgorICAg
ICAgICAidjAucWYxNiA9IHZhZGQodjEuaGYsIHYyLmhmKVxuIgorICAgICAgICAidjYudyA9IHZp
bG9nMih2MC5xZjE2KVxuIgorICAgICAgICAidm1lbXUoJVtvdXQwXSkgPSB2M1xuIgorICAgICAg
ICAidm1lbXUoJVtvdXQxXSkgPSB2NFxuIgorICAgICAgICAidm1lbXUoJVtvdXQyXSkgPSB2NVxu
IgorICAgICAgICAidm1lbXUoJVtvdXQzXSkgPSB2NlxuIgorICAgICAgICA6CisgICAgICAgIDog
W291dDBdICJyIigmb3V0cHV0WzBdKSwgW291dDFdICJyIigmb3V0cHV0WzFdKSwKKyAgICAgICAg
ICBbb3V0Ml0gInIiKCZvdXRwdXRbMl0pLCBbb3V0M10gInIiKCZvdXRwdXRbM10pCisgICAgICAg
IDogInIwIiwgInYwIiwgInYxIiwgInYyIiwgInYzIiwgInY0IiwgInY1IiwgInY2IiwgIm1lbW9y
eSIpOworCisgICAgZXhwZWN0X2goMCwgMHg3ZmZlKTsKKyAgICBleHBlY3RfaCgxLCAweDdmZmYp
OworICAgIGV4cGVjdF9oKDIsIDB4N2ZmZSk7CisgICAgZXhwZWN0X2goMywgMHg3ZmZmKTsKKyAg
ICBjaGVja19vdXRwdXRfaChfX0xJTkVfXywgNCk7Cit9CisKIC8qCiAgKiBBIG5lZ2F0aXZlIHBv
d2VyIG9mIHR3byBpcyByZXByZXNlbnRhYmxlIHdpdGggdGhlIGV4cG9uZW50IGJlbG93LCBzbyBp
dCBpcwogICogdGhlIGV4cG9uZW50IG9mIGEgc3VtIHdpdGggYSB6ZXJvLCBhcyBpbiB0aGUgbmVn
YXRpb24gb2YgYSB2YWx1ZSB0aGF0IHJvdW5kcwpAQCAtNTM2LDYgKzU3Nyw3IEBAIGludCBtYWlu
KCkKICAgICB0ZXN0X3FmMTYoKTsKICAgICB0ZXN0X3FmMzIoKTsKICAgICB0ZXN0X3FmX25lZ2F0
aXZlX3Bvd2VyX29mX3R3bygpOworICAgIHRlc3RfcWYxNl9pbG9nMl9uYW5faW5mKCk7CiAgICAg
dGVzdF9xZjMyX2JmX2NvbnZlcnNpb24oKTsKICAgICB0ZXN0X3FmX3plcm9fbmVnYXRpdmUoKTsK
ICAgICB0ZXN0X3FmX2VuY29kaW5nKCk7Ci0tIAoyLjM0LjEKCg==

