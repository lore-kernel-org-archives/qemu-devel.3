Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED64606A320
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eNK8FRVF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLPVUzps
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0se-0002p7-Ef; Wed, 16 Dec 2026 21:06:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sa-0002o9-Fd
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:01 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sY-00010m-EE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:00 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNuctk1919658
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4W0bdrH/HsO7KH05lHkNyQcsKyLyBxxr/MYVV5wF/ig=; b=eNK8FRVFmnyh6Wf0
 oBaKcOJOt6kdYkQAS+2le+IEXOtJOorCVEeWXo7V/WHR6gv5udL2Ti+yK9WGsSLc
 0KSpZbj+FL/IsbYGbAFd6pmmjrrnkWNkU85KiiLMdF372YZqFOUthnb/4RacS4mx
 L97Rl8ltGKzLrk5Z01DGdd+aG1/XtMq1Fyd6eLK40hIGv1GLYNmwRlbWPmy4T9Li
 9A9iGY0Vr1o9N0/oYhEZORor5RAE8y8r+qtFmaclHIqFMBLOaSU0snA4CMDqwUaq
 KeQonmJ6h84FsWkLYaG9Nl0yiCtnP9c9GaXkFUp/esBNfeQ984Rx9URBYRiUD9W+
 Tp880g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kty2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-383ec96a7deso284859eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473146; x=1798077946; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4W0bdrH/HsO7KH05lHkNyQcsKyLyBxxr/MYVV5wF/ig=;
 b=TLPVUzpsBWb+92n3100F/knyFXZUhsPe1DXYjUjIrNYjzIKyoG3E6YEmc8jGFmaA1A
 xBQKEfMdFKlropE9dOfU48QMaAj+ve9ZZhkc6GdgzkBhQey+f1+ry+UzVFlWu7ekxJyo
 fXyS+LAoebmS0gbV0P1ctFLb0jYMQRvWXnmnhHVFwAtH0dIHxMyN1jp0l/Jqb4NF26eH
 tJtd384EG4KXdv7A5xkH5D015K1Yo9LFcuntWMvhmYiVVENGJtbKf2/daaJ4pO1n0+bR
 d2MvsmNN5G90lPwIfemmBJDFbt0M2sMkyH3rAYt+LDDbZpW5zD2XgYx1yPnjvakw4z9r
 5FOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473146; x=1798077946;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4W0bdrH/HsO7KH05lHkNyQcsKyLyBxxr/MYVV5wF/ig=;
 b=ac5slPtRYQKfbbS8/3gHIv+wI8YBpnWJQJj1/2q+jAueQYEd1T3N16Klpz8ahS69eF
 OojgskUB54+hUQReH2S5QaW5MXgAJMJ8KGgPkukvm2jv2VOwmmK01P4zbJo5ACDdO7d+
 LsGJJscu0VB55vEbR0+Q8EsS15jgboUvC8Vpc2Renmrj1eHwdgVHcCz2C2ynXEiHdq66
 tfuX9V3q0XcmUmg8xsBC6K4wfm4dQKa/Mouei/sLh3O9qWiSaOfMVHmIZrK33MFa+rxH
 0EhbMclKS/MrR637AUZFzKf3nSRVPqjfLTfmVGVw4WSb1jTU2aljX+faHWxv7vY7LN6G
 bgaA==
X-Gm-Message-State: AB4q+uFPYkguUB1heBUACE1flwzFD1Oz5/nIttgX9M2fU2oOq6CICQJH
 myXKsgruZoI4OoNlunO54NL8K/KhnTscQ3moyMBtCURh1l97hF8pcPh104GmrJnCTg+V4iHJaf8
 T1jPqtYUPWe3f18TwGhe/GOglVGSKk4J9jm9hR/Zfg0Fhb1dSCpW3W6HYiGmfHvcBAw==
X-Gm-Gg: AZFdTZdEWJwmVwRwLJ4L7vrMLTmnjAWm9ZOKHqTk6+WkWS/umJsVjfUpm1McxTzZc+i
 IJh0TBF2p0Ds606FIeFQQpTEnu/PSQnf8MHZKLW7qqXLLckixux0mITNMnrBZ6+8+3/WNwLa0Sq
 6/z4ddY/IApi2rNeQeqBSMNxCJlGrd0jzOLCQUDp8xYOu9Q+tS/4kDqvUQMkYZImw/v7NYqpPrZ
 k+wKT5VmdNuUk047zE2AAgkrfK5/hsZehwcTiDLMnQRDw25VPYPDc0LImn8xHreZ7ukxsS0r73+
 9MKTAfsI1YnE6wHMqlBvc+620DxDmcUCPv87x4pLrvmakm4CV9eup/lbh3nEQStrAdS8IM5afi3
 +THRom2kUsswluP/viSy1IDRps+9AIUMqpIyrETFcpoTHtdw9HwXkK63zzdWYHJXItXNEOj4oar
 98xLuWaNT5jR1I0uK1sP7T4kClsNabG/yG
X-Received: by 2002:a05:7300:1483:b0:38a:5954:46c0 with SMTP id
 5a478bee46e88-38a725f4eb6mr310390eec.8.1797473145773; 
 Wed, 16 Dec 2026 18:05:45 -0800 (PST)
X-Received: by 2002:a05:7300:1483:b0:38a:5954:46c0 with SMTP id
 5a478bee46e88-38a725f4eb6mr310354eec.8.1797473145172; 
 Wed, 16 Dec 2026 18:05:45 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:43 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 20/35] target/hexagon: count HLX PMU events
Date: Wed, 16 Dec 2026 18:04:48 -0800
Message-Id: <20261217020503.579134-21-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: KEXEYAwqIXrf-dTG_qv2sIgMWmQuPkWo
X-Proofpoint-GUID: KEXEYAwqIXrf-dTG_qv2sIgMWmQuPkWo
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b23437a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=OjaVbwpNuaWNUtrElfcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXxFPUFEjhh0OU
 Ldn621m86sabArZINcnTj7dxv++AAZpXdtxTGIb5s0n8A7/c5nPij2IT7fyyfNBiO6ZvU10Ki7A
 G3b+qtCqt4N9zU5YMWFuAfuPosSzYS4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXxL4plQ13feqq
 2xr9gIKaB7EmDTSyTBybQ/ydtAYXE+XFSPyUqBbxoNrlqDUEJ1yr1Ub9MKJmpdaGIXAHw+m6VFp
 SCYcax4KCKW9AX81xZiPW+dlyICx4ew1+Tson7vXr//BSQFvwMx6AC19Sdj0c6Dq5NiVsk89wlx
 ps/vJujTpO5lCCZ1weuG6o9E/NdCYQzqZ5hs2EVQQ5T5iYGM9BWgIfZxQezzlg0kVgfjfsHVdVe
 BO2nWqXcgKkeaB0GhlCwTpEb8bm+EZAcp80Rsz6hT/G9Ssj+r2V6eRIgnISgk6KWmU70eNTkIxe
 j90ejeSZjuG7RJ3BAxwAsAdLCXUDhuHZfuQiaGxSwQgcPy2//skIorY4d/yBS/ZsR/LTI7WjUT8
 kTprq54iqXsTGfxahZHdiQcmV+2Vv33K5wpxbiKKmHvMCMGPqhcmiXI2lJ3n/jMW0jVG2dXOZde
 D80lFwyaYW4OB2hS7EQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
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
Y2FuIGZhdWx0LgoKUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZp
ZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2Fp
bkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29uL2NwdS5oICAgICAgICB8ICA4
ICsrKysrKystCiB0YXJnZXQvaGV4YWdvbi9wbXUuaCAgICAgICAgfCAyNSArKysrKysrKysrKysr
KysrKysrKysrKystCiB0YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMgfCAxOSArKysrKysrKysr
KysrKysrKysrCiB0YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYyAgfCAyMSArKysrKysrKysrKysr
KysrKysrKysKIDQgZmlsZXMgY2hhbmdlZCwgNzEgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS90YXJnZXQvaGV4YWdvbi9jcHUuaCBiL3RhcmdldC9oZXhhZ29uL2Nw
dS5oCmluZGV4IGRiM2FiNDhhZTI4Li4xNmZhZWQ1ZTUwZiAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hl
eGFnb24vY3B1LmgKKysrIGIvdGFyZ2V0L2hleGFnb24vY3B1LmgKQEAgLTE3MSw3ICsxNzEsMTMg
QEAgdHlwZWRlZiBzdHJ1Y3QgSGV4YWdvbkhWWENvbnRleHQgewogICAgIFgoaHZ4X3BpcGVfYWx1
KSBcCiAgICAgWChodnhfcGlwZV9tcHkpIFwKICAgICBYKGh2eF9waXBlX3NoaWZ0KSBcCi0gICAg
WChodnhfcGlwZV9wZXJtKQorICAgIFgoaHZ4X3BpcGVfcGVybSkgXAorICAgIFgoaGx4X3BhY2tl
dHMpIFwKKyAgICBYKGhseF9zbG90X2FsdSkgXAorICAgIFgoaGx4X3Nsb3Rfc2hpZnQpIFwKKyAg
ICBYKGhseF9zbG90X21weSkgXAorICAgIFgoaGx4X3Nsb3RfbGQpIFwKKyAgICBYKGhseF9zbG90
X3N0KQogCiAjZGVmaW5lIEhFWF9QTVVfVEFMTFlfRklFTEQoZikgdWludDMyX3QgZjsKICNkZWZp
bmUgTlVNX1BNVV9UQUxMSUVTIFwKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL3BtdS5oIGIv
dGFyZ2V0L2hleGFnb24vcG11LmgKaW5kZXggMGIzMzkxZTYxYWYuLjAxMDVhYTBkMmM5IDEwMDY0
NAotLS0gYS90YXJnZXQvaGV4YWdvbi9wbXUuaAorKysgYi90YXJnZXQvaGV4YWdvbi9wbXUuaApA
QCAtMzgsNiArMzgsMTQgQEAgZW51bSB7CiAgICAgSFZYUElQRV9NUFkgPSAweDEyOSwKICAgICBI
VlhQSVBFX1NISUZUID0gMHgxMmEsCiAgICAgSFZYUElQRV9QRVJNID0gMHgxMmIsCisgICAgSExY
RklGT19QS1QgPSAweDFhMiwKKyAgICBITFhMRCA9IDB4MWE2LAorICAgIEhMWFNUID0gMHgxYWEs
CisgICAgSExYU0xPVF9BTFUgPSAweDFhZiwKKyAgICBITFhTTE9UX1NISUZUID0gMHgxYjAsCisg
ICAgSExYU0xPVF9NUFkgPSAweDFiMSwKKyAgICBITFhTTE9UX0xEID0gMHgxYjIsCisgICAgSExY
U0xPVF9TVCA9IDB4MWIzLAogICAgIENZQ0xFU18xX0hWWF9DT05URVhUU19SVU5OSU5HID0gMHgx
MTUsCiAgICAgQ1lDTEVTXzJfSFZYX0NPTlRFWFRTX1JVTk5JTkcgPSAweDExNiwKICAgICBDWUNM
RVNfM19IVlhfQ09OVEVYVFNfUlVOTklORyA9IDB4MTE3LApAQCAtNzMsNyArODEsMjIgQEAgZW51
bSB7CiAgICAgREVDTF9QTVVfRVZFTlQoSFZYUElQRV9BTFUsICAgICAgICAweDEyOCkgXAogICAg
IERFQ0xfUE1VX0VWRU5UKEhWWFBJUEVfTVBZLCAgICAgICAgMHgxMjkpIFwKICAgICBERUNMX1BN
VV9FVkVOVChIVlhQSVBFX1NISUZULCAgICAgIDB4MTJhKSBcCi0gICAgREVDTF9QTVVfRVZFTlQo
SFZYUElQRV9QRVJNLCAgICAgICAweDEyYikKKyAgICBERUNMX1BNVV9FVkVOVChIVlhQSVBFX1BF
Uk0sICAgICAgIDB4MTJiKSBcCisgICAgREVDTF9QTVVfRVZFTlQoSExYRklGT19QS1QsICAgICAg
ICAweDFhMikgXAorICAgIERFQ0xfUE1VX0VWRU5UKEhMWExELCAgICAgICAgICAgICAgMHgxYTYp
IFwKKyAgICBERUNMX1BNVV9FVkVOVChITFhTVCwgICAgICAgICAgICAgIDB4MWFhKSBcCisgICAg
REVDTF9QTVVfRVZFTlQoSExYU0xPVF9BTFUsICAgICAgICAweDFhZikgXAorICAgIERFQ0xfUE1V
X0VWRU5UKEhMWFNMT1RfU0hJRlQsICAgICAgMHgxYjApIFwKKyAgICBERUNMX1BNVV9FVkVOVChI
TFhTTE9UX01QWSwgICAgICAgIDB4MWIxKSBcCisgICAgREVDTF9QTVVfRVZFTlQoSExYU0xPVF9M
RCwgICAgICAgICAweDFiMikgXAorICAgIERFQ0xfUE1VX0VWRU5UKEhMWFNMT1RfU1QsICAgICAg
ICAgMHgxYjMpCisKKy8qCisgKiBITFhMRC9ITFhTVCBjb3VudCBpbiB1bml0cyBvZiBvbmUgSFZY
LXNpemVkIGJlYXQsIHNvIGEgZnVsbCBITFggdmVjdG9yCisgKiBhY2Nlc3MgYWRkcyBITFhfVkVD
X1NJWkVfQllURVMgLyBITFhfUE1VX0JFQVRfQllURVMgdG8gdGhlIGV2ZW50LCBhcyBpbgorICog
dGhlIHJlZmVyZW5jZSBzaW11bGF0b3IuCisgKi8KKyNkZWZpbmUgSExYX1BNVV9CRUFUX0JZVEVT
IDEyOAogCiAjZGVmaW5lIE5VTV9QTVVfQ1RSUyAxMgogCmRpZmYgLS1naXQgYS90YXJnZXQvaGV4
YWdvbi9jcHVfaGVscGVyLmMgYi90YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMKaW5kZXggM2Vk
YWNjOTY3NTYuLmZmOWE3NmQ0ODQ0IDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9jcHVfaGVs
cGVyLmMKKysrIGIvdGFyZ2V0L2hleGFnb24vY3B1X2hlbHBlci5jCkBAIC0xNjAsNiArMTYwLDI1
IEBAIHN0YXRpYyB1aW50MzJfdCBoZXhhZ29uX3BtdV9ldmVudF9zdGF0cyhDUFVIZXhhZ29uU3Rh
dGUgKmVudiwgaW50IGV2ZW50KQogICAgIGNhc2UgSFZYUElQRV9QRVJNOgogICAgICAgICByZXR1
cm4gcG11X3N1bV9hbGwoUE1VX1RBTExZX0lOREVYKGh2eF9waXBlX3Blcm0pKTsKIAorICAgIGNh
c2UgSExYRklGT19QS1Q6CisgICAgICAgIHJldHVybiBwbXVfc3VtX2FsbChQTVVfVEFMTFlfSU5E
RVgoaGx4X3BhY2tldHMpKTsKKyAgICBjYXNlIEhMWFNMT1RfQUxVOgorICAgICAgICByZXR1cm4g
cG11X3N1bV9hbGwoUE1VX1RBTExZX0lOREVYKGhseF9zbG90X2FsdSkpOworICAgIGNhc2UgSExY
U0xPVF9TSElGVDoKKyAgICAgICAgcmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWCho
bHhfc2xvdF9zaGlmdCkpOworICAgIGNhc2UgSExYU0xPVF9NUFk6CisgICAgICAgIHJldHVybiBw
bXVfc3VtX2FsbChQTVVfVEFMTFlfSU5ERVgoaGx4X3Nsb3RfbXB5KSk7CisgICAgY2FzZSBITFhT
TE9UX0xEOgorICAgICAgICByZXR1cm4gcG11X3N1bV9hbGwoUE1VX1RBTExZX0lOREVYKGhseF9z
bG90X2xkKSk7CisgICAgY2FzZSBITFhTTE9UX1NUOgorICAgICAgICByZXR1cm4gcG11X3N1bV9h
bGwoUE1VX1RBTExZX0lOREVYKGhseF9zbG90X3N0KSk7CisgICAgY2FzZSBITFhMRDoKKyAgICAg
ICAgcmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWChobHhfc2xvdF9sZCkpICoKKyAg
ICAgICAgICAgICAgIChITFhfVkVDX1NJWkVfQllURVMgLyBITFhfUE1VX0JFQVRfQllURVMpOwor
ICAgIGNhc2UgSExYU1Q6CisgICAgICAgIHJldHVybiBwbXVfc3VtX2FsbChQTVVfVEFMTFlfSU5E
RVgoaGx4X3Nsb3Rfc3QpKSAqCisgICAgICAgICAgICAgICAoSExYX1ZFQ19TSVpFX0JZVEVTIC8g
SExYX1BNVV9CRUFUX0JZVEVTKTsKKwogICAgIGRlZmF1bHQ6CiAgICAgICAgIHJldHVybiAwOwog
ICAgIH0KZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0ZS5jIGIvdGFyZ2V0L2hl
eGFnb24vdHJhbnNsYXRlLmMKaW5kZXggYWI3MzkwNzZkNzguLmUyODhiNzY5ZTJhIDEwMDY0NAot
LS0gYS90YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYworKysgYi90YXJnZXQvaGV4YWdvbi90cmFu
c2xhdGUuYwpAQCAtODY2LDYgKzg2Niw3IEBAIHN0YXRpYyB2b2lkIGdlbl9zdGFydF9wYWNrZXQo
RGlzYXNDb250ZXh0ICpjdHgpCiAgICAgICAgICBjaGVja19mb3JfYXR0cmliKCZjdHgtPnBrdCwg
QV9MT0FEKSB8fAogICAgICAgICAgY2hlY2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfU1RPUkUp
IHx8CiAgICAgICAgICBjaGVja19mb3JfYXR0cmliKCZjdHgtPnBrdCwgQV9DVklfVk0pIHx8Cisg
ICAgICAgICBjaGVja19mb3JfYXR0cmliKCZjdHgtPnBrdCwgQV9ITFhfTUVNKSB8fAogICAgICAg
ICAgY2hlY2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfSE1YKSB8fAogICAgICAgICAgcGt0X3Jl
YWRzX3VwbXVjbnQoJmN0eC0+cGt0KSkpIHsKICAgICAgICAgZ2VuX3BtdV9mbHVzaChjdHgpOwpA
QCAtMTQzMCw2ICsxNDMxLDIzIEBAIHN0YXRpYyB2b2lkIHVwZGF0ZV9wbXVfY291bnRlcnMoRGlz
YXNDb250ZXh0ICpjdHgpCiAgICAgICAgICAgICAgICAgcGVuZC0+Y29tbWl0dGVkX3N0b3Jlcysr
OwogICAgICAgICAgICAgfQogICAgICAgICB9CisgICAgICAgIGlmIChHRVRfQVRUUklCKG9wY29k
ZSwgQV9ITFgpKSB7CisgICAgICAgICAgICAvKiBUaGUgSExYIHBpcGVzIGFyZSB0aGUgc2xvdHMg
dGhlIGluc3RydWN0aW9uIGlzIHJlc3RyaWN0ZWQgdG8uICovCisgICAgICAgICAgICBpZiAoR0VU
X0FUVFJJQihvcGNvZGUsIEFfSExYX01FTSkpIHsKKyAgICAgICAgICAgICAgICBpZiAoR0VUX0FU
VFJJQihvcGNvZGUsIEFfTE9BRCkpIHsKKyAgICAgICAgICAgICAgICAgICAgcGVuZC0+aGx4X3Ns
b3RfbGQrKzsKKyAgICAgICAgICAgICAgICB9IGVsc2UgaWYgKEdFVF9BVFRSSUIob3Bjb2RlLCBB
X1NUT1JFKSkgeworICAgICAgICAgICAgICAgICAgICBwZW5kLT5obHhfc2xvdF9zdCsrOworICAg
ICAgICAgICAgICAgIH0KKyAgICAgICAgICAgIH0gZWxzZSBpZiAoR0VUX0FUVFJJQihvcGNvZGUs
IEFfSExYX01QWSkpIHsKKyAgICAgICAgICAgICAgICBwZW5kLT5obHhfc2xvdF9tcHkrKzsKKyAg
ICAgICAgICAgIH0gZWxzZSBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfSExYX1NISUZUKSkgewor
ICAgICAgICAgICAgICAgIHBlbmQtPmhseF9zbG90X3NoaWZ0Kys7CisgICAgICAgICAgICB9IGVs
c2UgaWYgKEdFVF9BVFRSSUIob3Bjb2RlLCBBX0hMWF9DT01NT05fQUxVKSkgeworICAgICAgICAg
ICAgICAgIHBlbmQtPmhseF9zbG90X2FsdSsrOworICAgICAgICAgICAgfQorICAgICAgICAgICAg
Y29udGludWU7CisgICAgICAgIH0KICAgICAgICAgaWYgKCFHRVRfQVRUUklCKG9wY29kZSwgQV9D
VkkpKSB7CiAgICAgICAgICAgICBjb250aW51ZTsKICAgICAgICAgfQpAQCAtMTQ2MCw2ICsxNDc4
LDkgQEAgc3RhdGljIHZvaWQgdXBkYXRlX3BtdV9jb3VudGVycyhEaXNhc0NvbnRleHQgKmN0eCkK
ICAgICBpZiAoY3R4LT5wa3QucGt0X2hhc19odngpIHsKICAgICAgICAgcGVuZC0+aHZ4X3BhY2tl
dHMrKzsKICAgICB9CisgICAgaWYgKGN0eC0+cGt0LnBrdF9oYXNfaGx4KSB7CisgICAgICAgIHBl
bmQtPmhseF9wYWNrZXRzKys7CisgICAgfQogfQogI2VuZGlmCiAKLS0gCjIuMzQuMQoK

