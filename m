Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C18606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4s7GFmS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOyH2t3q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPgU-0006bF-Tj; Sat, 12 Dec 2026 11:10:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPg0-0006NL-Uh
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPfy-0002Qu-VT
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:24 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58dPp3806729
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bGUcyV4o7zwA8VvFS5VsdM0PxBA3AqGSFe8zcvOFuWM=; b=o4s7GFmSlCSThvzu
 VGtSS6ZTw8VukLv/4UpXfaAKKpYul+IR3CNYyqSCgSAifA0WlI1Eu/svcEtKJu5r
 CAsyqHnM3jNfVhojKy2g7BOlA0kkDe60/NnNBxWkCGHkdfoOvnTwMJkwG3E3FTer
 krbeIeze6zl/XxQy9vZs+Jr76YuPdz7Lro15jDTjotvOsHW9EdY1Qm6NhvdgLBGM
 9HrAoe2aCl/3u1TcaelXTUR8n59btZu095mbPv2NVHsVPV4C1JMmE/keAV4x00GW
 Dxzi56iG5/UJ/oia8+PV6CfuQiWXrRTgg1HjWHkouPgEiXzWHVtM3tRgAo8GSEQ/
 pxif4Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk610q1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:10:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a0f79047so2105445eec.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 08:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797091821; x=1797696621; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bGUcyV4o7zwA8VvFS5VsdM0PxBA3AqGSFe8zcvOFuWM=;
 b=DOyH2t3qp5ax0JzdxudvYmpuHJ6E21mid5Q2iitG3XQ8NJeVzj6hgV3WY4vG9iFGx6
 K5W8vz7i1fsCBhcfUaaJM1A75/YFskJWhl8VrTmO9++MAsOhSRtJuRmbfZld76NVMZva
 sCoO73tus5Q+OMbwfvuiv8yIybCmGYXePh08Xwpe9ND2lBlKBnOTikcyxt1S7UfMby0r
 b2ZeBk0LzxLaQTCuwobmkiI6q5izBTuZbMENw+5/mkIBY1VWLR+GjcPCDyMiY3UrPeDV
 Fp2ltjs1kugVqzU6rdF+u1qd84OG05ZinyYAjv4HAE4io2Fzv85bHHWXnXerc2LHRmvg
 KBUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797091821; x=1797696621;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bGUcyV4o7zwA8VvFS5VsdM0PxBA3AqGSFe8zcvOFuWM=;
 b=yw65xvnC1coyEOg/P+q0Q3sPV/ycVjdqe0Y97o0mECf+sPRVtinGuT6Mhn45BjaPKh
 ValI1yxFgQm2FCzGYF2PK7PMd6BKVDo/oqFwD3xgAxObiQV2Knb2ZREUikLRKbm0Lvkb
 SKTcfI5b9/hu62qpg/kKv4USZzLx2wpmXkBFtYE7Vfmmj0UwXVpvdRCSgql6g6ATn/2z
 WDsMuF1r8wSi53wzyjsDdFYj1hxYMOZUvh+ZeIjSnKRZfeITGcCZdAFNM1GQoyz7sx9k
 28oQxYpJHK4th/Btpy0KElDbUe2P98UlEcWpbJk7rUFMSRRKgp1NFT1B65bjE1hmaUKs
 V1Ng==
X-Gm-Message-State: AB4q+uGIaEhGp6JB/0/vWF10lebPL1lTIBWa1n5WseH2zKoe1D+PxAjJ
 tyd1dbmNvfLMRr1RVggKOmbC6XPMh40kqAbea6LOpLWL5//KuTd6+a7NZhHizpFK4Ipd1ljIO1B
 Y/tFoxwMbhoRQFUpOGGmE8Y3hTqiwV7dHg6mdsegirP+W7o+vSjPVty1tuDvjHXkTZQ==
X-Gm-Gg: AZFdTZcUsHKe1XyU4pLwhXlWdWUjWdtuBaCq6W+NZd4rcgW4MVUPpruJi0el+0SsY1h
 6XzAkkXkTYN85nkwS0VBEbdoj9skIa/wT3Duhl08SRS9q88/exEDJPP4Xc2uhbcGJ7INJuaE10W
 3vsdBppZlrHHatxOtjAtyFMrJwLEXcrZBUr2KUCIPFPnx7vILZf874g14dowsudFPX9GBxygsoQ
 HDRbNApViNl5LWGNOolw0CIPHsQR3Z0q0d/EuxPpFT4I9Atn+2983vnuc+DwMW4X9jg7nHV/+pl
 nhSVO12a8JtmFm/cBZ4pZgg741oEBMJUMbVD+bwTT+qaYoRnz1kUEm2kawHfnENThlhwqdwMZup
 kI8ubWZXh/f+wdTgeYplgbtiX+HcdIWHEhIdwuKlbUp/h3vwroY/HishgAEnWT2YR7PJv3Axypy
 CmAlkIR1AMu1up1h4xE2BH
X-Received: by 2002:a05:7301:e22:b0:387:2ecc:c5bc with SMTP id
 5a478bee46e88-389f644e44cmr2795806eec.41.1797091820732; 
 Sat, 12 Dec 2026 08:10:20 -0800 (PST)
X-Received: by 2002:a05:7301:e22:b0:387:2ecc:c5bc with SMTP id
 5a478bee46e88-389f644e44cmr2795782eec.41.1797091820186; 
 Sat, 12 Dec 2026 08:10:20 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770bd70sm8210730eec.24.2026.12.12.08.10.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 08:10:19 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 08/10] target/hexagon: count HLX PMU events
Date: Sat, 12 Dec 2026 08:09:50 -0800
Message-Id: <20261212160952.1363423-9-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfX1Q9m66LpPA8v
 BcLOXoFDBT5w32SUuLCNPKN0Gp6gIBpmW6UlJ1IntXefKsmo96bo1qDpAXI1RzfYqlKCNSRHYdi
 3/LnLsRJTRRlAM+vzQGitrE35O1gcfxoFOUF45OCpkWE+jillLQ57iv6IoxdULWVf1Ng/10aJCT
 GCzK16VAv9NmdaRvYz9vMezLYU9tBfOvZh8Y3Qkj9p9N9ZNpK3bIcZ95lwj7OGzlZKkPFdMb8E7
 WYsEDDZpFgj6oDi/YQnMA8sErKmuwxBeR+n7cwqknraQ8czfsp37HvheVRhNAT9nvwae1ztwjvB
 KmimyMFOwh9+BEs47hhv/VJe8JiW+yQuCL4ClNzGyTNLLnfMSz1M97ledl8usZRXdqBdKgtfQWS
 zNH+h6Zs0gHpj1ZD+01hJF11X3X/xEdE0vlAQkQmF/oeapdei6SkWfYszwALktujiUQ//wREq4F
 mvE6sEdU0M86IG8dJEg==
X-Proofpoint-GUID: kN-jKji5rhFZcWaKblCI-E_cegCBI_ux
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfX63Bi/j2JNmE6
 /pJYTaOIOSWxzIkZL2xRYX2HLHl3RO7G2P5FLLGSKg6EXhJ226DFXgIh927cb+MbFO81crXaSS4
 EUS5rJSQB3D7wa1hnW0R0zTL9OrK6Uo=
X-Proofpoint-ORIG-GUID: kN-jKji5rhFZcWaKblCI-E_cegCBI_ux
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1d71ed cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=OjaVbwpNuaWNUtrElfcA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120064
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

Q291bnQgSExYIHBhY2tldHMsIHRoZSB1c2Ugb2YgdGhlIEhMWCBleGVjdXRpb24gc2xvdHMsIGFu
ZCBITFggdmVjdG9yCmxvYWRzIGFuZCBzdG9yZXMuICBUaGUgc2xvdCBldmVudHMgYXJlIGRlcml2
ZWQgZnJvbSB0aGUgaW5zdHJ1Y3Rpb24KYXR0cmlidXRlczogdGhlIHNsb3QgZWFjaCBITFggaW5z
dHJ1Y3Rpb24gaXMgcmVzdHJpY3RlZCB0by4gIFRoZSBsb2FkCmFuZCBzdG9yZSBldmVudHMgY291
bnQgaW4gdW5pdHMgb2Ygb25lIEhWWC1zaXplZCBiZWF0LCBhcyB0aGUgcmVmZXJlbmNlCnNpbXVs
YXRvciBkb2VzLCBzbyBlYWNoIEhMWCB2ZWN0b3IgYWNjZXNzIGFkZHMKSExYX1ZFQ19TSVpFX0JZ
VEVTIC8gSExYX1BNVV9CRUFUX0JZVEVTIHRvIHRoZW0uCgpQYWNrZXRzIHdpdGggSExYIG1lbW9y
eSBhY2Nlc3NlcyBhbHNvIGZsdXNoIHRoZSBwZW5kaW5nIHRhbGxpZXMgZmlyc3QsCmFzIHRoZXkg
Y2FuIGZhdWx0LgoKU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVh
bGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29uL2NwdS5oICAgICAgICB8ICA4ICsrKysrKyst
CiB0YXJnZXQvaGV4YWdvbi9wbXUuaCAgICAgICAgfCAyNSArKysrKysrKysrKysrKysrKysrKysr
KystCiB0YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMgfCAxOSArKysrKysrKysrKysrKysrKysr
CiB0YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYyAgfCAyMSArKysrKysrKysrKysrKysrKysrKysK
IDQgZmlsZXMgY2hhbmdlZCwgNzEgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS90YXJnZXQvaGV4YWdvbi9jcHUuaCBiL3RhcmdldC9oZXhhZ29uL2NwdS5oCmluZGV4
IGRiM2FiNDhhZTI4Li4xNmZhZWQ1ZTUwZiAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hleGFnb24vY3B1
LmgKKysrIGIvdGFyZ2V0L2hleGFnb24vY3B1LmgKQEAgLTE3MSw3ICsxNzEsMTMgQEAgdHlwZWRl
ZiBzdHJ1Y3QgSGV4YWdvbkhWWENvbnRleHQgewogICAgIFgoaHZ4X3BpcGVfYWx1KSBcCiAgICAg
WChodnhfcGlwZV9tcHkpIFwKICAgICBYKGh2eF9waXBlX3NoaWZ0KSBcCi0gICAgWChodnhfcGlw
ZV9wZXJtKQorICAgIFgoaHZ4X3BpcGVfcGVybSkgXAorICAgIFgoaGx4X3BhY2tldHMpIFwKKyAg
ICBYKGhseF9zbG90X2FsdSkgXAorICAgIFgoaGx4X3Nsb3Rfc2hpZnQpIFwKKyAgICBYKGhseF9z
bG90X21weSkgXAorICAgIFgoaGx4X3Nsb3RfbGQpIFwKKyAgICBYKGhseF9zbG90X3N0KQogCiAj
ZGVmaW5lIEhFWF9QTVVfVEFMTFlfRklFTEQoZikgdWludDMyX3QgZjsKICNkZWZpbmUgTlVNX1BN
VV9UQUxMSUVTIFwKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL3BtdS5oIGIvdGFyZ2V0L2hl
eGFnb24vcG11LmgKaW5kZXggMGIzMzkxZTYxYWYuLjAxMDVhYTBkMmM5IDEwMDY0NAotLS0gYS90
YXJnZXQvaGV4YWdvbi9wbXUuaAorKysgYi90YXJnZXQvaGV4YWdvbi9wbXUuaApAQCAtMzgsNiAr
MzgsMTQgQEAgZW51bSB7CiAgICAgSFZYUElQRV9NUFkgPSAweDEyOSwKICAgICBIVlhQSVBFX1NI
SUZUID0gMHgxMmEsCiAgICAgSFZYUElQRV9QRVJNID0gMHgxMmIsCisgICAgSExYRklGT19QS1Qg
PSAweDFhMiwKKyAgICBITFhMRCA9IDB4MWE2LAorICAgIEhMWFNUID0gMHgxYWEsCisgICAgSExY
U0xPVF9BTFUgPSAweDFhZiwKKyAgICBITFhTTE9UX1NISUZUID0gMHgxYjAsCisgICAgSExYU0xP
VF9NUFkgPSAweDFiMSwKKyAgICBITFhTTE9UX0xEID0gMHgxYjIsCisgICAgSExYU0xPVF9TVCA9
IDB4MWIzLAogICAgIENZQ0xFU18xX0hWWF9DT05URVhUU19SVU5OSU5HID0gMHgxMTUsCiAgICAg
Q1lDTEVTXzJfSFZYX0NPTlRFWFRTX1JVTk5JTkcgPSAweDExNiwKICAgICBDWUNMRVNfM19IVlhf
Q09OVEVYVFNfUlVOTklORyA9IDB4MTE3LApAQCAtNzMsNyArODEsMjIgQEAgZW51bSB7CiAgICAg
REVDTF9QTVVfRVZFTlQoSFZYUElQRV9BTFUsICAgICAgICAweDEyOCkgXAogICAgIERFQ0xfUE1V
X0VWRU5UKEhWWFBJUEVfTVBZLCAgICAgICAgMHgxMjkpIFwKICAgICBERUNMX1BNVV9FVkVOVChI
VlhQSVBFX1NISUZULCAgICAgIDB4MTJhKSBcCi0gICAgREVDTF9QTVVfRVZFTlQoSFZYUElQRV9Q
RVJNLCAgICAgICAweDEyYikKKyAgICBERUNMX1BNVV9FVkVOVChIVlhQSVBFX1BFUk0sICAgICAg
IDB4MTJiKSBcCisgICAgREVDTF9QTVVfRVZFTlQoSExYRklGT19QS1QsICAgICAgICAweDFhMikg
XAorICAgIERFQ0xfUE1VX0VWRU5UKEhMWExELCAgICAgICAgICAgICAgMHgxYTYpIFwKKyAgICBE
RUNMX1BNVV9FVkVOVChITFhTVCwgICAgICAgICAgICAgIDB4MWFhKSBcCisgICAgREVDTF9QTVVf
RVZFTlQoSExYU0xPVF9BTFUsICAgICAgICAweDFhZikgXAorICAgIERFQ0xfUE1VX0VWRU5UKEhM
WFNMT1RfU0hJRlQsICAgICAgMHgxYjApIFwKKyAgICBERUNMX1BNVV9FVkVOVChITFhTTE9UX01Q
WSwgICAgICAgIDB4MWIxKSBcCisgICAgREVDTF9QTVVfRVZFTlQoSExYU0xPVF9MRCwgICAgICAg
ICAweDFiMikgXAorICAgIERFQ0xfUE1VX0VWRU5UKEhMWFNMT1RfU1QsICAgICAgICAgMHgxYjMp
CisKKy8qCisgKiBITFhMRC9ITFhTVCBjb3VudCBpbiB1bml0cyBvZiBvbmUgSFZYLXNpemVkIGJl
YXQsIHNvIGEgZnVsbCBITFggdmVjdG9yCisgKiBhY2Nlc3MgYWRkcyBITFhfVkVDX1NJWkVfQllU
RVMgLyBITFhfUE1VX0JFQVRfQllURVMgdG8gdGhlIGV2ZW50LCBhcyBpbgorICogdGhlIHJlZmVy
ZW5jZSBzaW11bGF0b3IuCisgKi8KKyNkZWZpbmUgSExYX1BNVV9CRUFUX0JZVEVTIDEyOAogCiAj
ZGVmaW5lIE5VTV9QTVVfQ1RSUyAxMgogCmRpZmYgLS1naXQgYS90YXJnZXQvaGV4YWdvbi9jcHVf
aGVscGVyLmMgYi90YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMKaW5kZXggM2VkYWNjOTY3NTYu
LmZmOWE3NmQ0ODQ0IDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMKKysr
IGIvdGFyZ2V0L2hleGFnb24vY3B1X2hlbHBlci5jCkBAIC0xNjAsNiArMTYwLDI1IEBAIHN0YXRp
YyB1aW50MzJfdCBoZXhhZ29uX3BtdV9ldmVudF9zdGF0cyhDUFVIZXhhZ29uU3RhdGUgKmVudiwg
aW50IGV2ZW50KQogICAgIGNhc2UgSFZYUElQRV9QRVJNOgogICAgICAgICByZXR1cm4gcG11X3N1
bV9hbGwoUE1VX1RBTExZX0lOREVYKGh2eF9waXBlX3Blcm0pKTsKIAorICAgIGNhc2UgSExYRklG
T19QS1Q6CisgICAgICAgIHJldHVybiBwbXVfc3VtX2FsbChQTVVfVEFMTFlfSU5ERVgoaGx4X3Bh
Y2tldHMpKTsKKyAgICBjYXNlIEhMWFNMT1RfQUxVOgorICAgICAgICByZXR1cm4gcG11X3N1bV9h
bGwoUE1VX1RBTExZX0lOREVYKGhseF9zbG90X2FsdSkpOworICAgIGNhc2UgSExYU0xPVF9TSElG
VDoKKyAgICAgICAgcmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWChobHhfc2xvdF9z
aGlmdCkpOworICAgIGNhc2UgSExYU0xPVF9NUFk6CisgICAgICAgIHJldHVybiBwbXVfc3VtX2Fs
bChQTVVfVEFMTFlfSU5ERVgoaGx4X3Nsb3RfbXB5KSk7CisgICAgY2FzZSBITFhTTE9UX0xEOgor
ICAgICAgICByZXR1cm4gcG11X3N1bV9hbGwoUE1VX1RBTExZX0lOREVYKGhseF9zbG90X2xkKSk7
CisgICAgY2FzZSBITFhTTE9UX1NUOgorICAgICAgICByZXR1cm4gcG11X3N1bV9hbGwoUE1VX1RB
TExZX0lOREVYKGhseF9zbG90X3N0KSk7CisgICAgY2FzZSBITFhMRDoKKyAgICAgICAgcmV0dXJu
IHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWChobHhfc2xvdF9sZCkpICoKKyAgICAgICAgICAg
ICAgIChITFhfVkVDX1NJWkVfQllURVMgLyBITFhfUE1VX0JFQVRfQllURVMpOworICAgIGNhc2Ug
SExYU1Q6CisgICAgICAgIHJldHVybiBwbXVfc3VtX2FsbChQTVVfVEFMTFlfSU5ERVgoaGx4X3Ns
b3Rfc3QpKSAqCisgICAgICAgICAgICAgICAoSExYX1ZFQ19TSVpFX0JZVEVTIC8gSExYX1BNVV9C
RUFUX0JZVEVTKTsKKwogICAgIGRlZmF1bHQ6CiAgICAgICAgIHJldHVybiAwOwogICAgIH0KZGlm
ZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0ZS5jIGIvdGFyZ2V0L2hleGFnb24vdHJh
bnNsYXRlLmMKaW5kZXggYWI3MzkwNzZkNzguLmUyODhiNzY5ZTJhIDEwMDY0NAotLS0gYS90YXJn
ZXQvaGV4YWdvbi90cmFuc2xhdGUuYworKysgYi90YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYwpA
QCAtODY2LDYgKzg2Niw3IEBAIHN0YXRpYyB2b2lkIGdlbl9zdGFydF9wYWNrZXQoRGlzYXNDb250
ZXh0ICpjdHgpCiAgICAgICAgICBjaGVja19mb3JfYXR0cmliKCZjdHgtPnBrdCwgQV9MT0FEKSB8
fAogICAgICAgICAgY2hlY2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfU1RPUkUpIHx8CiAgICAg
ICAgICBjaGVja19mb3JfYXR0cmliKCZjdHgtPnBrdCwgQV9DVklfVk0pIHx8CisgICAgICAgICBj
aGVja19mb3JfYXR0cmliKCZjdHgtPnBrdCwgQV9ITFhfTUVNKSB8fAogICAgICAgICAgY2hlY2tf
Zm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfSE1YKSB8fAogICAgICAgICAgcGt0X3JlYWRzX3VwbXVj
bnQoJmN0eC0+cGt0KSkpIHsKICAgICAgICAgZ2VuX3BtdV9mbHVzaChjdHgpOwpAQCAtMTQzMCw2
ICsxNDMxLDIzIEBAIHN0YXRpYyB2b2lkIHVwZGF0ZV9wbXVfY291bnRlcnMoRGlzYXNDb250ZXh0
ICpjdHgpCiAgICAgICAgICAgICAgICAgcGVuZC0+Y29tbWl0dGVkX3N0b3JlcysrOwogICAgICAg
ICAgICAgfQogICAgICAgICB9CisgICAgICAgIGlmIChHRVRfQVRUUklCKG9wY29kZSwgQV9ITFgp
KSB7CisgICAgICAgICAgICAvKiBUaGUgSExYIHBpcGVzIGFyZSB0aGUgc2xvdHMgdGhlIGluc3Ry
dWN0aW9uIGlzIHJlc3RyaWN0ZWQgdG8uICovCisgICAgICAgICAgICBpZiAoR0VUX0FUVFJJQihv
cGNvZGUsIEFfSExYX01FTSkpIHsKKyAgICAgICAgICAgICAgICBpZiAoR0VUX0FUVFJJQihvcGNv
ZGUsIEFfTE9BRCkpIHsKKyAgICAgICAgICAgICAgICAgICAgcGVuZC0+aGx4X3Nsb3RfbGQrKzsK
KyAgICAgICAgICAgICAgICB9IGVsc2UgaWYgKEdFVF9BVFRSSUIob3Bjb2RlLCBBX1NUT1JFKSkg
eworICAgICAgICAgICAgICAgICAgICBwZW5kLT5obHhfc2xvdF9zdCsrOworICAgICAgICAgICAg
ICAgIH0KKyAgICAgICAgICAgIH0gZWxzZSBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfSExYX01Q
WSkpIHsKKyAgICAgICAgICAgICAgICBwZW5kLT5obHhfc2xvdF9tcHkrKzsKKyAgICAgICAgICAg
IH0gZWxzZSBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfSExYX1NISUZUKSkgeworICAgICAgICAg
ICAgICAgIHBlbmQtPmhseF9zbG90X3NoaWZ0Kys7CisgICAgICAgICAgICB9IGVsc2UgaWYgKEdF
VF9BVFRSSUIob3Bjb2RlLCBBX0hMWF9DT01NT05fQUxVKSkgeworICAgICAgICAgICAgICAgIHBl
bmQtPmhseF9zbG90X2FsdSsrOworICAgICAgICAgICAgfQorICAgICAgICAgICAgY29udGludWU7
CisgICAgICAgIH0KICAgICAgICAgaWYgKCFHRVRfQVRUUklCKG9wY29kZSwgQV9DVkkpKSB7CiAg
ICAgICAgICAgICBjb250aW51ZTsKICAgICAgICAgfQpAQCAtMTQ2MCw2ICsxNDc4LDkgQEAgc3Rh
dGljIHZvaWQgdXBkYXRlX3BtdV9jb3VudGVycyhEaXNhc0NvbnRleHQgKmN0eCkKICAgICBpZiAo
Y3R4LT5wa3QucGt0X2hhc19odngpIHsKICAgICAgICAgcGVuZC0+aHZ4X3BhY2tldHMrKzsKICAg
ICB9CisgICAgaWYgKGN0eC0+cGt0LnBrdF9oYXNfaGx4KSB7CisgICAgICAgIHBlbmQtPmhseF9w
YWNrZXRzKys7CisgICAgfQogfQogI2VuZGlmCiAKLS0gCjIuMzQuMQoK

