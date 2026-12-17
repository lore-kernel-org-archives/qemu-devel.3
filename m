Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42982606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OEsj1Q5i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LuAH6Ttd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sf-0002pQ-BA; Wed, 16 Dec 2026 21:06:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sY-0002nj-SZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:59 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sW-0000zz-PV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:58 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNuMCc1918882
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 beRKo89q2mGUY3XoE9UsBh+Z+IUVkkPYMsmXkQ/qaxA=; b=OEsj1Q5imjjZyjCD
 bTHniiejat9CQktKNFcwi/PW+rECTJAVauByieWYJgNikKKLxNN5w50uoEY85lyJ
 xavEZHxFKy48RWEfXl5SlhMKzNOaNZnxdX/JpsRmzJLftQ9HgvGIv+9+ZsHXwPfM
 dvrcVCJ1pWw5xmbdjh084y1YAgPkIZUw+q7FrGvNbOKzZ+XeDmEZu1aGkf4QHpK3
 qGJDxkdbVP6pohCCZPolhDB8nNrrJD2ZzrbpLoMKl76G6E+N681fyRyTptFjBEy7
 bcjS0tpb7IiMgiP2I0R64Ll4F22hzmP7Au8yxtJwdXrE6ttLRuEMKkYrjmrzd3jx
 qep/wg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0ktxh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:45 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso210794eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473144; x=1798077944; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=beRKo89q2mGUY3XoE9UsBh+Z+IUVkkPYMsmXkQ/qaxA=;
 b=LuAH6TtdWKb6zbNLyufsiBT8VVt9ZF932FQMqP43SkWDXF0qkYc0q3cRB94vPa1oQC
 WP4L5q4jwmzykuE7+58bGFnhxMG8TbFbS0zsqfMYx91DlZNorPYvvcRG4quqUvlB0Kg4
 Qw4PnnAJwb/T58OX1tI2/iVCf9Shcr3VC8gsYZPsiNTfFlc7BwgqVfqKoaCo01h+7aEn
 T0UDuoLscZsVUcvYwVsDO+Hrtvmq3KQovx8GCCtpBsIPeSZRDBZz3WPKWrBf2LVatxe6
 lIsyfmkt32ktbrBQw5qbY0amdYxCF+qe4T5jrnRCoXY+9AwKKkhfdNzhNnQGmFwN6MMT
 /N1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473144; x=1798077944;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=beRKo89q2mGUY3XoE9UsBh+Z+IUVkkPYMsmXkQ/qaxA=;
 b=KvRrBW5qi3LdRwmjdgAfNiaP2Qjxsib9mcptLX8OPAAis1C/M9oONfAKUDY2gpu27o
 edJatVogaNlE9T8XEjiezz5wIljOwW6xmq6G5DMU98fuqrGWn4lqYsRdikQ+BsxXw9Q8
 Uh+QYyd3C/U/sV7fxTf1HMiYUIPqFbw/2AOf8YMOx334vXIkBMj9FY4kic11Cp9DFOjK
 yBYlDkIo5G2LOuwxUpsTPypIdBFxh83Dh2VCRJMLo2lgboduyIas04i6rs9JegeMRsgE
 prOXrD6y5SNpnSaQNMoYo58lkv8q8Qe+W7Mq6gE8OaedBY3vcHrH3YDrlOOMC6R8S5wt
 Muqw==
X-Gm-Message-State: AB4q+uGo8F51a4Faab4BBPIX2WCa4CfuUtxEwfDOLGYELFLINpHaAN0E
 SsEBw1u7QmgMe5JVK/GGn7gvPRqFdWkBDtEX/wX94fbxxErd+iw9dc+ckEA+ViK4nDFbsPmIlIX
 hIeukAW7Mq+YnKZL6QY2nfT9Z/xcHAlZ7L2y7340AB+r91Ln+9o3Unkq0Tin1uIo0dg==
X-Gm-Gg: AZFdTZeVANJtE+yofv5UAnqOPdCapvOEfnfpvO9Go9CXBiJrgGwQcsyqRITHzmOU7t1
 A3qzcT/+g0MB6Xn0a3BCCugHL18i0rA9okEURkHddzx6/yOwX/bU/cRJJyMXd4ip42Bc5SNjt0v
 N7D9h0yMiM+XeDRU5sEiizFmptyh9HoUeiEc2Jpmkcnqt8ThaVWqkOANl2yGfBcfNiEX/8Gq6Oq
 iPudpf7e2luqZjcFLqcguBkOXAsS7YfFhrTV6Ujb6l6wTXJGU7p5VxuYsH6hwz0P8RWJvIOxMVb
 uXU+LsbZE81aLjLZwRio774qNdLdY8PasyxWR0bCHJuTCqsZMsFVt7L6eY39o4uCgBKS3kEkV8L
 yfUoghYAc1GYJxcRzDlTWWrDWHSDAe4DH9ZqhtJmmKX1hfM5baDSIvUOuKPwhUarqRGX9n5pyGw
 nWewMcRC1LzyIMnUJj6ugsi8L6zC27COc6
X-Received: by 2002:a05:7300:1150:10b0:36e:b3e6:ebe7 with SMTP id
 5a478bee46e88-38a7264cc8bmr184179eec.26.1797473143976; 
 Wed, 16 Dec 2026 18:05:43 -0800 (PST)
X-Received: by 2002:a05:7300:1150:10b0:36e:b3e6:ebe7 with SMTP id
 5a478bee46e88-38a7264cc8bmr184158eec.26.1797473143440; 
 Wed, 16 Dec 2026 18:05:43 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:42 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 19/35] target/hexagon: count HVX PMU events
Date: Wed, 16 Dec 2026 18:04:47 -0800
Message-Id: <20261217020503.579134-20-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: 2ffEG7iJtn6e4nnyVhjEfK4Rmj-Mq5sS
X-Proofpoint-GUID: 2ffEG7iJtn6e4nnyVhjEfK4Rmj-Mq5sS
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b234379 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ZM9OExqChKcp5QmjLsYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX1kwdveiIaxmU
 s9f/JbgrFzGgEj92wLLIXt+Iq8xioIS8pJ/Pkvk3IWfzJTqgUHCh2uDkdiJY6DT7aVenRwbuK7d
 ks/AD1x5y8gkjn2F5t9AOLfT6j7CkYQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX/sHc1PDWQHDw
 hcXHvZsIvbF9LI9bqopMlQjudK1fH8sl9L+MwRN9e7wqZFfo+rGabsh5O9Rn2p99BUXg0zvtn4G
 00esLnQ5XeAesMGm6riwSvpX13KvowNV1z1tNu2n+frT3bNOrSurJG3l+sjKtpRIuAoz9SJs7Xl
 yp6KkpGkWBOZyg//TOaILrv7yT5mp7a/gsE9NbeeI94xH91MJs48FU5nMQYC93KfX7o7aaER6+b
 zS3rIbxHxzl/WNcTDlJeSNZ3qDuSzbJ7O8UEnbenLZLXV2j48y0XbaRuZ/bZXT8WnDyC2Lzd3DL
 IL8Xb5Z0p1PQvEvhvi1+xE0HKENxsKdCaaRHqdx2cXO3IMzNH9znBFOc3d+79lp7HQbNvKLkxk6
 24ze80cTI1T57AIMca9eyGzKEGPUG1SPIcgFepP0fgMBrEpiLx+DGB4Vt4Uisb8cHlVA72oxrXB
 byGHYu1a5PjFXtzy0Ew==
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

Q291bnQgSFZYIHBhY2tldHMgYW5kIHRoZSB1c2Ugb2YgdGhlIEhWWCBwaXBlcy4gIFRoZSBwaXBl
IGV2ZW50cyBhcmUKZGVyaXZlZCBmcm9tIHRoZSBpbnN0cnVjdGlvbiBhdHRyaWJ1dGVzIG9mIHRo
ZSBIVlggaW5zdHJ1Y3Rpb25zIGluIGEKcGFja2V0LiAgT3BzIHRoYXQgY2FuIHJ1biBpbiBtb3Jl
IHRoYW4gb25lIGtpbmQgb2YgcGlwZSBhcmUgbm90CmF0dHJpYnV0ZWQgdG8gYW55LCBiZWNhdXNl
IGRlY29kZSBjYW4ndCB0ZWxsIHdoaWNoIHBpcGUgZXhlY3V0ZXMgdGhlbS4KClBhY2tldHMgd2l0
aCBIVlggbG9hZHMgYW5kIHN0b3JlcyBhbHNvIGZsdXNoIHRoZSBwZW5kaW5nIHRhbGxpZXMgZmly
c3QsCmFzIHRoZXkgY2FuIGZhdWx0LgoKUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBp
ZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2Fp
biA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29uL2NwdS5o
ICAgICAgICB8ICA4ICsrKysrKystCiB0YXJnZXQvaGV4YWdvbi9wbXUuaCAgICAgICAgfCAyMCAr
KysrKysrKysrKysrKysrKysrLQogdGFyZ2V0L2hleGFnb24vY3B1X2hlbHBlci5jIHwgMTIgKysr
KysrKysrKysrCiB0YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYyAgfCAyOCArKysrKysrKysrKysr
KysrKysrKysrKysrKysrCiA0IGZpbGVzIGNoYW5nZWQsIDY2IGluc2VydGlvbnMoKyksIDIgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vY3B1LmggYi90YXJnZXQvaGV4
YWdvbi9jcHUuaAppbmRleCAyOWQyNGNiOTM0MC4uZGIzYWI0OGFlMjggMTAwNjQ0Ci0tLSBhL3Rh
cmdldC9oZXhhZ29uL2NwdS5oCisrKyBiL3RhcmdldC9oZXhhZ29uL2NwdS5oCkBAIC0xNjMsOSAr
MTYzLDE1IEBAIHR5cGVkZWYgc3RydWN0IEhleGFnb25IVlhDb250ZXh0IHsKICAqLwogI2RlZmlu
ZSBIRVhfUE1VX1RBTExJRVMoWCkgXAogICAgIFgobnVtX3BhY2tldHMpIFwKKyAgICBYKHhlX3Bh
Y2tldHMpIFwKICAgICBYKGNvbW1pdHRlZF9sb2FkcykgXAogICAgIFgoY29tbWl0dGVkX3N0b3Jl
cykgXAotICAgIFgoY29tbWl0dGVkX21lbW9wcykKKyAgICBYKGNvbW1pdHRlZF9tZW1vcHMpIFwK
KyAgICBYKGh2eF9wYWNrZXRzKSBcCisgICAgWChodnhfcGlwZV9hbHUpIFwKKyAgICBYKGh2eF9w
aXBlX21weSkgXAorICAgIFgoaHZ4X3BpcGVfc2hpZnQpIFwKKyAgICBYKGh2eF9waXBlX3Blcm0p
CiAKICNkZWZpbmUgSEVYX1BNVV9UQUxMWV9GSUVMRChmKSB1aW50MzJfdCBmOwogI2RlZmluZSBO
VU1fUE1VX1RBTExJRVMgXApkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vcG11LmggYi90YXJn
ZXQvaGV4YWdvbi9wbXUuaAppbmRleCA4OTc4MDVmODQ1Yy4uMGIzMzkxZTYxYWYgMTAwNjQ0Ci0t
LSBhL3RhcmdldC9oZXhhZ29uL3BtdS5oCisrKyBiL3RhcmdldC9oZXhhZ29uL3BtdS5oCkBAIC0z
Miw2ICszMiwxOCBAQCBlbnVtIHsKICAgICBDT01NSVRURURfTEQgPSAweDAzMCwKICAgICBDT01N
SVRURURfU1QgPSAweDAzMSwKICAgICBDT01NSVRURURfTUVNT1AgPSAweDAzMiwKKyAgICBIVlhf
UEtUID0gMHgxMTEsCisgICAgSFZYX1BLVF9USFJFQUQgPSAweDExMiwKKyAgICBIVlhQSVBFX0FM
VSA9IDB4MTI4LAorICAgIEhWWFBJUEVfTVBZID0gMHgxMjksCisgICAgSFZYUElQRV9TSElGVCA9
IDB4MTJhLAorICAgIEhWWFBJUEVfUEVSTSA9IDB4MTJiLAorICAgIENZQ0xFU18xX0hWWF9DT05U
RVhUU19SVU5OSU5HID0gMHgxMTUsCisgICAgQ1lDTEVTXzJfSFZYX0NPTlRFWFRTX1JVTk5JTkcg
PSAweDExNiwKKyAgICBDWUNMRVNfM19IVlhfQ09OVEVYVFNfUlVOTklORyA9IDB4MTE3LAorICAg
IENZQ0xFU180X0hWWF9DT05URVhUU19SVU5OSU5HID0gMHgxMmMsCisgICAgQ1lDTEVTXzVfSFZY
X0NPTlRFWFRTX1JVTk5JTkcgPSAweDE5MSwKKyAgICBDWUNMRVNfNl9IVlhfQ09OVEVYVFNfUlVO
TklORyA9IDB4MTkyLAogfTsKIAogI2RlZmluZSBIRVhfUE1VX0lNUExFTUVOVEVEX0VWRU5UUyBc
CkBAIC01NSw3ICs2NywxMyBAQCBlbnVtIHsKICAgICBERUNMX1BNVV9FVkVOVChDT01NSVRURURf
UEtUX1QxNSwgIDB4MWNjKSBcCiAgICAgREVDTF9QTVVfRVZFTlQoQ09NTUlUVEVEX0xELCAgICAg
ICAweDAzMCkgXAogICAgIERFQ0xfUE1VX0VWRU5UKENPTU1JVFRFRF9TVCwgICAgICAgMHgwMzEp
IFwKLSAgICBERUNMX1BNVV9FVkVOVChDT01NSVRURURfTUVNT1AsICAgIDB4MDMyKQorICAgIERF
Q0xfUE1VX0VWRU5UKENPTU1JVFRFRF9NRU1PUCwgICAgMHgwMzIpIFwKKyAgICBERUNMX1BNVV9F
VkVOVChIVlhfUEtULCAgICAgICAgICAgIDB4MTExKSBcCisgICAgREVDTF9QTVVfRVZFTlQoSFZY
X1BLVF9USFJFQUQsICAgICAweDExMikgXAorICAgIERFQ0xfUE1VX0VWRU5UKEhWWFBJUEVfQUxV
LCAgICAgICAgMHgxMjgpIFwKKyAgICBERUNMX1BNVV9FVkVOVChIVlhQSVBFX01QWSwgICAgICAg
IDB4MTI5KSBcCisgICAgREVDTF9QTVVfRVZFTlQoSFZYUElQRV9TSElGVCwgICAgICAweDEyYSkg
XAorICAgIERFQ0xfUE1VX0VWRU5UKEhWWFBJUEVfUEVSTSwgICAgICAgMHgxMmIpCiAKICNkZWZp
bmUgTlVNX1BNVV9DVFJTIDEyCiAKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxw
ZXIuYyBiL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYwppbmRleCA2MDVmOGI3ZmVkNy4uM2Vk
YWNjOTY3NTYgMTAwNjQ0Ci0tLSBhL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYworKysgYi90
YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMKQEAgLTExMiw2ICsxMTIsOCBAQCBzdGF0aWMgdWlu
dDMyX3QgaGV4YWdvbl9wbXVfZXZlbnRfc3RhdHMoQ1BVSGV4YWdvblN0YXRlICplbnYsIGludCBl
dmVudCkKIAogICAgIGNhc2UgQ09NTUlUVEVEX1BLVF9BTlk6CiAgICAgICAgIHJldHVybiBwbXVf
c3VtX2FsbChQTVVfVEFMTFlfSU5ERVgobnVtX3BhY2tldHMpKTsKKyAgICBjYXNlIEhWWF9QS1Q6
CisgICAgICAgIHJldHVybiBwbXVfc3VtX2FsbChQTVVfVEFMTFlfSU5ERVgoaHZ4X3BhY2tldHMp
KTsKIAogICAgIGNhc2UgQ09NTUlUVEVEX1BLVF9UMDoKICAgICBjYXNlIENPTU1JVFRFRF9QS1Rf
VDE6CkBAIC0xNDcsNiArMTQ5LDE2IEBAIHN0YXRpYyB1aW50MzJfdCBoZXhhZ29uX3BtdV9ldmVu
dF9zdGF0cyhDUFVIZXhhZ29uU3RhdGUgKmVudiwgaW50IGV2ZW50KQogICAgICAgICByZXR1cm4g
cG11X3N1bV9hbGwoUE1VX1RBTExZX0lOREVYKGNvbW1pdHRlZF9zdG9yZXMpKTsKICAgICBjYXNl
IENPTU1JVFRFRF9NRU1PUDoKICAgICAgICAgcmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9J
TkRFWChjb21taXR0ZWRfbWVtb3BzKSk7CisgICAgY2FzZSBIVlhfUEtUX1RIUkVBRDoKKyAgICAg
ICAgcmV0dXJuIGVudi0+cG11X3RhbGx5LnhlX3BhY2tldHM7CisgICAgY2FzZSBIVlhQSVBFX0FM
VToKKyAgICAgICAgcmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWChodnhfcGlwZV9h
bHUpKTsKKyAgICBjYXNlIEhWWFBJUEVfTVBZOgorICAgICAgICByZXR1cm4gcG11X3N1bV9hbGwo
UE1VX1RBTExZX0lOREVYKGh2eF9waXBlX21weSkpOworICAgIGNhc2UgSFZYUElQRV9TSElGVDoK
KyAgICAgICAgcmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWChodnhfcGlwZV9zaGlm
dCkpOworICAgIGNhc2UgSFZYUElQRV9QRVJNOgorICAgICAgICByZXR1cm4gcG11X3N1bV9hbGwo
UE1VX1RBTExZX0lOREVYKGh2eF9waXBlX3Blcm0pKTsKIAogICAgIGRlZmF1bHQ6CiAgICAgICAg
IHJldHVybiAwOwpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmMgYi90YXJn
ZXQvaGV4YWdvbi90cmFuc2xhdGUuYwppbmRleCA5Zjg3NjY5M2Q0YS4uYWI3MzkwNzZkNzggMTAw
NjQ0Ci0tLSBhL3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0ZS5jCisrKyBiL3RhcmdldC9oZXhhZ29u
L3RyYW5zbGF0ZS5jCkBAIC04NjUsNiArODY1LDcgQEAgc3RhdGljIHZvaWQgZ2VuX3N0YXJ0X3Bh
Y2tldChEaXNhc0NvbnRleHQgKmN0eCkKICAgICAgICAgIGNoZWNrX2Zvcl9hdHRyaWIoJmN0eC0+
cGt0LCBBX0dVRVNUKSB8fAogICAgICAgICAgY2hlY2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFf
TE9BRCkgfHwKICAgICAgICAgIGNoZWNrX2Zvcl9hdHRyaWIoJmN0eC0+cGt0LCBBX1NUT1JFKSB8
fAorICAgICAgICAgY2hlY2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfQ1ZJX1ZNKSB8fAogICAg
ICAgICAgY2hlY2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfSE1YKSB8fAogICAgICAgICAgcGt0
X3JlYWRzX3VwbXVjbnQoJmN0eC0+cGt0KSkpIHsKICAgICAgICAgZ2VuX3BtdV9mbHVzaChjdHgp
OwpAQCAtMTQyOSw5ICsxNDMwLDM2IEBAIHN0YXRpYyB2b2lkIHVwZGF0ZV9wbXVfY291bnRlcnMo
RGlzYXNDb250ZXh0ICpjdHgpCiAgICAgICAgICAgICAgICAgcGVuZC0+Y29tbWl0dGVkX3N0b3Jl
cysrOwogICAgICAgICAgICAgfQogICAgICAgICB9CisgICAgICAgIGlmICghR0VUX0FUVFJJQihv
cGNvZGUsIEFfQ1ZJKSkgeworICAgICAgICAgICAgY29udGludWU7CisgICAgICAgIH0KKyAgICAg
ICAgLyoKKyAgICAgICAgICogRG91YmxlLXZlY3RvciBvcHMgb2NjdXB5IHR3byBwaXBlcyBvZiB0
aGVpciBraW5kLiAgT3BzIHRoYXQgY2FuCisgICAgICAgICAqIHVzZSBtb3JlIHRoYW4gb25lIGtp
bmQgb2YgcGlwZSBhcmVuJ3QgYXR0cmlidXRlZCB0byBhbnksIGFzIGRlY29kZQorICAgICAgICAg
KiBhdHRyaWJ1dGVzIGFsb25lIGRvbid0IHNheSB3aGljaCBwaXBlIGV4ZWN1dGVzIHRoZW0uCisg
ICAgICAgICAqLworICAgICAgICBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfQ1ZJX1ZBKSkgewor
ICAgICAgICAgICAgcGVuZC0+aHZ4X3BpcGVfYWx1Kys7CisgICAgICAgIH0gZWxzZSBpZiAoR0VU
X0FUVFJJQihvcGNvZGUsIEFfQ1ZJX1ZBX0RWKSkgeworICAgICAgICAgICAgcGVuZC0+aHZ4X3Bp
cGVfYWx1ICs9IDI7CisgICAgICAgIH0gZWxzZSBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfQ1ZJ
X1ZYKSkgeworICAgICAgICAgICAgcGVuZC0+aHZ4X3BpcGVfbXB5Kys7CisgICAgICAgIH0gZWxz
ZSBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfQ1ZJX1ZYX0RWKSkgeworICAgICAgICAgICAgcGVu
ZC0+aHZ4X3BpcGVfbXB5ICs9IDI7CisgICAgICAgIH0gZWxzZSBpZiAoR0VUX0FUVFJJQihvcGNv
ZGUsIEFfQ1ZJX1ZTKSkgeworICAgICAgICAgICAgcGVuZC0+aHZ4X3BpcGVfc2hpZnQrKzsKKyAg
ICAgICAgfSBlbHNlIGlmIChHRVRfQVRUUklCKG9wY29kZSwgQV9DVklfVlApKSB7CisgICAgICAg
ICAgICBwZW5kLT5odnhfcGlwZV9wZXJtKys7CisgICAgICAgIH0KICAgICB9CiAKICAgICBwZW5k
LT5udW1fcGFja2V0cysrOworICAgIGlmIChjdHgtPmh2eF9jb3Byb2NfZW5hYmxlZCkgeworICAg
ICAgICBwZW5kLT54ZV9wYWNrZXRzKys7CisgICAgfQorICAgIGlmIChjdHgtPnBrdC5wa3RfaGFz
X2h2eCkgeworICAgICAgICBwZW5kLT5odnhfcGFja2V0cysrOworICAgIH0KIH0KICNlbmRpZgog
Ci0tIAoyLjM0LjEKCg==

