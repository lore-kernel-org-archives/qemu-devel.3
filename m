Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F393606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyKUTgqe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANV3BB3B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPgc-0006gt-Gx; Sat, 12 Dec 2026 11:11:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPfz-0006NF-AC
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPfx-0002HY-BQ
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:23 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58TQU2231773
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:10:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wg6rsRdu6XvQMVnBvrjOFdNP77vSu3tbckBVvf8l3v4=; b=EyKUTgqeIlOlXynI
 PlY6CAJTeU8gEgTB9M6XvFdSMDgBkJ6v41ex2+r7DDWO+rRg9YbxB0tiehK0r0aA
 s4Og32idmePsgMiGOf//aQETtTkZhC6Yjvq5EVOILbhnoOM47jQssPzii9WPbAD+
 XhwclOcmhghXNK/6G9GRfyO1EcJAa35dMiUcLeZZOhjJD9+vviKCZhqiqwBZoA36
 JCjInASOFdLr62H1QrMFimtWX3vbxAjki8noJhMlpprtFLRo4z5zCNFMoAdNK0Dp
 mqbpHil2igz9R3IaL/UWRlPdKwXzpHlf4tEjGZtLUKWGSDn6eDC4G9NqG1mh4juS
 58bOdw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhks0mj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:10:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38751f8cc15so2135940eec.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 08:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797091819; x=1797696619; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wg6rsRdu6XvQMVnBvrjOFdNP77vSu3tbckBVvf8l3v4=;
 b=ANV3BB3BE7YSZj++wF/kpHdQ9OvDp9e4m/9NMQiZf8Vzguybv1gj+HjheSyQGj6QIh
 kIWuRDRqWwhNbPzizxzsDawmFF6biSJCv1Pnlx49GZucFVUFBQrVBMJjvwsfw8ZKNjNE
 +ipB6ws0XLYnNBETMd8ppCAOc+tTBE3Y1XkKFoayfLRmn4U5Fefz2cyyI9JdijcRq3jk
 PEl0Tx5TeSyNqg+5U1hdDmvISQyyHqXwwCGXknJTchn0Nn3XnV1uEBpU/Ao7Uq3mSQFK
 Lnu/LfAthgJkqCNJIId9ueLk8UnxSBJWgTbNpQMmKCcL8Nbna2WWys/LTiRWsDJ5k4bt
 eePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797091819; x=1797696619;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wg6rsRdu6XvQMVnBvrjOFdNP77vSu3tbckBVvf8l3v4=;
 b=q1GeP3GbhenlomMQIV9W8xNDOaOQIN+xoUgeXcvGYCL4y/CTz9ASrTnSeIbytu3YZp
 aplaEwHHh+n6/KuWdNAuzfkBcWTCSKletqQBnML+3sTGCR84at1lqpy3BGKuDvxndJn9
 VNstx1zres+Y8YN2BeFjiMPMlu2gNeXTHnhaquV2hSbQBUpFmJzIHlSAfBEi1+rtbnbP
 ODpew1YimzpFlAi6WmgMkTSFF4MDPHT0gZcNjSa65rWzltCKoVbtxts7t0JqV8frkP8L
 +TIIvpOPcUK5FWSr0uQj9JFIclYV9j0jG3d/XxR7UkT10y7cVzK0gFf9jcXQUhIVhBrK
 CuvA==
X-Gm-Message-State: AB4q+uE4cvO/UIw9Y6xgXXfnAB9rYYDby/YSJ+xhlUyvVKxDvVUvSFox
 LiDyCXf1QVZJaS+tvxKW7k0CBmz40yI4LA5TOPl8FNufHAxatF+SNN/7AwFvWvekNWsCKHmSfcP
 OTnoSDYTOU1991j6vdUcVijH35LjHLeVnF3wl0q7189GztLTLyyzrV2HMDdNaWWcvVw==
X-Gm-Gg: AZFdTZek3MXAXhVP+opcS/8/ktiV5Krr6jRCXNQUOjs0ZfIMGPXfWVEdh2XRDY8abPS
 wMkGi7i6JaWuVWZ18xAURmn6rbPHUtKsv+smNje5OT31Wq/j1xGQm/1Xw83rmpDzAMDsv2pXcmK
 /gKASWW6nJN/WlHRFsEMWskqaFXQ/QICucaS/7Zr0sqb3pazpzCHn+G+1d1ZQPoS1Jk3LeGL6ic
 RHBOxVLjDbZLFuqiPW0WHCjdNXDmL9WT/Biry7FnK5VQgtNzka9OXO+rrb9sWZdSs1H0Advfko+
 MzCZbDVze/hXyBVQrJhbyE25Xh7i9FZz1qI9x7ZQmuj9f6C9+SVqD+mqyiJ+ruBw6eSXiB+ZRRY
 9MbwLGe29Vgq2gJp/NJ3rZJmJdhZRLofvCeIHiiWmGha3Je3pWzSamtBJUALeg+/UGsjwjc/jBZ
 3irei0zwJOKPS2IrI9Z3Be
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id
 5a478bee46e88-389f634421cmr2533531eec.18.1797091819348; 
 Sat, 12 Dec 2026 08:10:19 -0800 (PST)
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id
 5a478bee46e88-389f634421cmr2533517eec.18.1797091818756; 
 Sat, 12 Dec 2026 08:10:18 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770bd70sm8210730eec.24.2026.12.12.08.10.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 08:10:18 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 07/10] target/hexagon: count HVX PMU events
Date: Sat, 12 Dec 2026 08:09:49 -0800
Message-Id: <20261212160952.1363423-8-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfX3ECloJABOvha
 w8sPYyp/KveuRj2gPUy+qQ3w3dnwtxvvrUThn34lsV0W8eUjFcU9aiHn2I0r5La6i2bSmRR7i4n
 ZbF6ePSztIAt7Fxon1MgVnBTf2fKdqY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfX6cIripoddIDd
 O+iqE/1XUtKpeVfK7aI+liBgkQLSpMEfN3gDz9U8+E1UAFVqihYb2DeCEX9Bgvk0GTVThbC3zOd
 OJ1dtg5F2bRCMH4fDXEXNEsNPeqB4slliJKuji7k608ofLTa1oJGXHbjeQFUIy68kcRrP0AS1jI
 Zuu1gqbvsLp97IzA+5VwjSmyHJILk0OJplx1c3VecVJ3tTGTL4JG2vuWAdTXg8o8C25wAoqlvKf
 NuhqFk+LPE5vF9kLxomxGNFPAx27ilqHip4PyewV/fUqMtFz0CmIBN1SgwxVhUGOGWHBoIoZPTc
 yiC+Kg4vlNa9fHv6Y/0mtBWsfcwijKcWQzsgyiL8EoJz/7Shuteqn2eMbhvvt1FcUt2CohwSMcc
 n689rlMzHYkpaRNI3or/xEDC6KUyjVaCS1m9oS8Se/vpzstTo7t+J1bU9aUj3SMI8NwHqY0tN6L
 fxWm9h0MLLxORRncnxw==
X-Proofpoint-GUID: xf4rldKQNryU7fN-tyMBNwQT5qqkCk-T
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1d71ec cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ZM9OExqChKcp5QmjLsYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: xf4rldKQNryU7fN-tyMBNwQT5qqkCk-T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120064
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
c3QsCmFzIHRoZXkgY2FuIGZhdWx0LgoKU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4u
Y2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29uL2NwdS5oICAgICAgICB8
ICA4ICsrKysrKystCiB0YXJnZXQvaGV4YWdvbi9wbXUuaCAgICAgICAgfCAyMCArKysrKysrKysr
KysrKysrKysrLQogdGFyZ2V0L2hleGFnb24vY3B1X2hlbHBlci5jIHwgMTIgKysrKysrKysrKysr
CiB0YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYyAgfCAyOCArKysrKysrKysrKysrKysrKysrKysr
KysrKysrCiA0IGZpbGVzIGNoYW5nZWQsIDY2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vY3B1LmggYi90YXJnZXQvaGV4YWdvbi9jcHUu
aAppbmRleCAyOWQyNGNiOTM0MC4uZGIzYWI0OGFlMjggMTAwNjQ0Ci0tLSBhL3RhcmdldC9oZXhh
Z29uL2NwdS5oCisrKyBiL3RhcmdldC9oZXhhZ29uL2NwdS5oCkBAIC0xNjMsOSArMTYzLDE1IEBA
IHR5cGVkZWYgc3RydWN0IEhleGFnb25IVlhDb250ZXh0IHsKICAqLwogI2RlZmluZSBIRVhfUE1V
X1RBTExJRVMoWCkgXAogICAgIFgobnVtX3BhY2tldHMpIFwKKyAgICBYKHhlX3BhY2tldHMpIFwK
ICAgICBYKGNvbW1pdHRlZF9sb2FkcykgXAogICAgIFgoY29tbWl0dGVkX3N0b3JlcykgXAotICAg
IFgoY29tbWl0dGVkX21lbW9wcykKKyAgICBYKGNvbW1pdHRlZF9tZW1vcHMpIFwKKyAgICBYKGh2
eF9wYWNrZXRzKSBcCisgICAgWChodnhfcGlwZV9hbHUpIFwKKyAgICBYKGh2eF9waXBlX21weSkg
XAorICAgIFgoaHZ4X3BpcGVfc2hpZnQpIFwKKyAgICBYKGh2eF9waXBlX3Blcm0pCiAKICNkZWZp
bmUgSEVYX1BNVV9UQUxMWV9GSUVMRChmKSB1aW50MzJfdCBmOwogI2RlZmluZSBOVU1fUE1VX1RB
TExJRVMgXApkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vcG11LmggYi90YXJnZXQvaGV4YWdv
bi9wbXUuaAppbmRleCA4OTc4MDVmODQ1Yy4uMGIzMzkxZTYxYWYgMTAwNjQ0Ci0tLSBhL3Rhcmdl
dC9oZXhhZ29uL3BtdS5oCisrKyBiL3RhcmdldC9oZXhhZ29uL3BtdS5oCkBAIC0zMiw2ICszMiwx
OCBAQCBlbnVtIHsKICAgICBDT01NSVRURURfTEQgPSAweDAzMCwKICAgICBDT01NSVRURURfU1Qg
PSAweDAzMSwKICAgICBDT01NSVRURURfTUVNT1AgPSAweDAzMiwKKyAgICBIVlhfUEtUID0gMHgx
MTEsCisgICAgSFZYX1BLVF9USFJFQUQgPSAweDExMiwKKyAgICBIVlhQSVBFX0FMVSA9IDB4MTI4
LAorICAgIEhWWFBJUEVfTVBZID0gMHgxMjksCisgICAgSFZYUElQRV9TSElGVCA9IDB4MTJhLAor
ICAgIEhWWFBJUEVfUEVSTSA9IDB4MTJiLAorICAgIENZQ0xFU18xX0hWWF9DT05URVhUU19SVU5O
SU5HID0gMHgxMTUsCisgICAgQ1lDTEVTXzJfSFZYX0NPTlRFWFRTX1JVTk5JTkcgPSAweDExNiwK
KyAgICBDWUNMRVNfM19IVlhfQ09OVEVYVFNfUlVOTklORyA9IDB4MTE3LAorICAgIENZQ0xFU180
X0hWWF9DT05URVhUU19SVU5OSU5HID0gMHgxMmMsCisgICAgQ1lDTEVTXzVfSFZYX0NPTlRFWFRT
X1JVTk5JTkcgPSAweDE5MSwKKyAgICBDWUNMRVNfNl9IVlhfQ09OVEVYVFNfUlVOTklORyA9IDB4
MTkyLAogfTsKIAogI2RlZmluZSBIRVhfUE1VX0lNUExFTUVOVEVEX0VWRU5UUyBcCkBAIC01NSw3
ICs2NywxMyBAQCBlbnVtIHsKICAgICBERUNMX1BNVV9FVkVOVChDT01NSVRURURfUEtUX1QxNSwg
IDB4MWNjKSBcCiAgICAgREVDTF9QTVVfRVZFTlQoQ09NTUlUVEVEX0xELCAgICAgICAweDAzMCkg
XAogICAgIERFQ0xfUE1VX0VWRU5UKENPTU1JVFRFRF9TVCwgICAgICAgMHgwMzEpIFwKLSAgICBE
RUNMX1BNVV9FVkVOVChDT01NSVRURURfTUVNT1AsICAgIDB4MDMyKQorICAgIERFQ0xfUE1VX0VW
RU5UKENPTU1JVFRFRF9NRU1PUCwgICAgMHgwMzIpIFwKKyAgICBERUNMX1BNVV9FVkVOVChIVlhf
UEtULCAgICAgICAgICAgIDB4MTExKSBcCisgICAgREVDTF9QTVVfRVZFTlQoSFZYX1BLVF9USFJF
QUQsICAgICAweDExMikgXAorICAgIERFQ0xfUE1VX0VWRU5UKEhWWFBJUEVfQUxVLCAgICAgICAg
MHgxMjgpIFwKKyAgICBERUNMX1BNVV9FVkVOVChIVlhQSVBFX01QWSwgICAgICAgIDB4MTI5KSBc
CisgICAgREVDTF9QTVVfRVZFTlQoSFZYUElQRV9TSElGVCwgICAgICAweDEyYSkgXAorICAgIERF
Q0xfUE1VX0VWRU5UKEhWWFBJUEVfUEVSTSwgICAgICAgMHgxMmIpCiAKICNkZWZpbmUgTlVNX1BN
VV9DVFJTIDEyCiAKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYyBiL3Rh
cmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYwppbmRleCA2MDVmOGI3ZmVkNy4uM2VkYWNjOTY3NTYg
MTAwNjQ0Ci0tLSBhL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYworKysgYi90YXJnZXQvaGV4
YWdvbi9jcHVfaGVscGVyLmMKQEAgLTExMiw2ICsxMTIsOCBAQCBzdGF0aWMgdWludDMyX3QgaGV4
YWdvbl9wbXVfZXZlbnRfc3RhdHMoQ1BVSGV4YWdvblN0YXRlICplbnYsIGludCBldmVudCkKIAog
ICAgIGNhc2UgQ09NTUlUVEVEX1BLVF9BTlk6CiAgICAgICAgIHJldHVybiBwbXVfc3VtX2FsbChQ
TVVfVEFMTFlfSU5ERVgobnVtX3BhY2tldHMpKTsKKyAgICBjYXNlIEhWWF9QS1Q6CisgICAgICAg
IHJldHVybiBwbXVfc3VtX2FsbChQTVVfVEFMTFlfSU5ERVgoaHZ4X3BhY2tldHMpKTsKIAogICAg
IGNhc2UgQ09NTUlUVEVEX1BLVF9UMDoKICAgICBjYXNlIENPTU1JVFRFRF9QS1RfVDE6CkBAIC0x
NDcsNiArMTQ5LDE2IEBAIHN0YXRpYyB1aW50MzJfdCBoZXhhZ29uX3BtdV9ldmVudF9zdGF0cyhD
UFVIZXhhZ29uU3RhdGUgKmVudiwgaW50IGV2ZW50KQogICAgICAgICByZXR1cm4gcG11X3N1bV9h
bGwoUE1VX1RBTExZX0lOREVYKGNvbW1pdHRlZF9zdG9yZXMpKTsKICAgICBjYXNlIENPTU1JVFRF
RF9NRU1PUDoKICAgICAgICAgcmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWChjb21t
aXR0ZWRfbWVtb3BzKSk7CisgICAgY2FzZSBIVlhfUEtUX1RIUkVBRDoKKyAgICAgICAgcmV0dXJu
IGVudi0+cG11X3RhbGx5LnhlX3BhY2tldHM7CisgICAgY2FzZSBIVlhQSVBFX0FMVToKKyAgICAg
ICAgcmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWChodnhfcGlwZV9hbHUpKTsKKyAg
ICBjYXNlIEhWWFBJUEVfTVBZOgorICAgICAgICByZXR1cm4gcG11X3N1bV9hbGwoUE1VX1RBTExZ
X0lOREVYKGh2eF9waXBlX21weSkpOworICAgIGNhc2UgSFZYUElQRV9TSElGVDoKKyAgICAgICAg
cmV0dXJuIHBtdV9zdW1fYWxsKFBNVV9UQUxMWV9JTkRFWChodnhfcGlwZV9zaGlmdCkpOworICAg
IGNhc2UgSFZYUElQRV9QRVJNOgorICAgICAgICByZXR1cm4gcG11X3N1bV9hbGwoUE1VX1RBTExZ
X0lOREVYKGh2eF9waXBlX3Blcm0pKTsKIAogICAgIGRlZmF1bHQ6CiAgICAgICAgIHJldHVybiAw
OwpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmMgYi90YXJnZXQvaGV4YWdv
bi90cmFuc2xhdGUuYwppbmRleCA5Zjg3NjY5M2Q0YS4uYWI3MzkwNzZkNzggMTAwNjQ0Ci0tLSBh
L3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0ZS5jCisrKyBiL3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0
ZS5jCkBAIC04NjUsNiArODY1LDcgQEAgc3RhdGljIHZvaWQgZ2VuX3N0YXJ0X3BhY2tldChEaXNh
c0NvbnRleHQgKmN0eCkKICAgICAgICAgIGNoZWNrX2Zvcl9hdHRyaWIoJmN0eC0+cGt0LCBBX0dV
RVNUKSB8fAogICAgICAgICAgY2hlY2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfTE9BRCkgfHwK
ICAgICAgICAgIGNoZWNrX2Zvcl9hdHRyaWIoJmN0eC0+cGt0LCBBX1NUT1JFKSB8fAorICAgICAg
ICAgY2hlY2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfQ1ZJX1ZNKSB8fAogICAgICAgICAgY2hl
Y2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfSE1YKSB8fAogICAgICAgICAgcGt0X3JlYWRzX3Vw
bXVjbnQoJmN0eC0+cGt0KSkpIHsKICAgICAgICAgZ2VuX3BtdV9mbHVzaChjdHgpOwpAQCAtMTQy
OSw5ICsxNDMwLDM2IEBAIHN0YXRpYyB2b2lkIHVwZGF0ZV9wbXVfY291bnRlcnMoRGlzYXNDb250
ZXh0ICpjdHgpCiAgICAgICAgICAgICAgICAgcGVuZC0+Y29tbWl0dGVkX3N0b3JlcysrOwogICAg
ICAgICAgICAgfQogICAgICAgICB9CisgICAgICAgIGlmICghR0VUX0FUVFJJQihvcGNvZGUsIEFf
Q1ZJKSkgeworICAgICAgICAgICAgY29udGludWU7CisgICAgICAgIH0KKyAgICAgICAgLyoKKyAg
ICAgICAgICogRG91YmxlLXZlY3RvciBvcHMgb2NjdXB5IHR3byBwaXBlcyBvZiB0aGVpciBraW5k
LiAgT3BzIHRoYXQgY2FuCisgICAgICAgICAqIHVzZSBtb3JlIHRoYW4gb25lIGtpbmQgb2YgcGlw
ZSBhcmVuJ3QgYXR0cmlidXRlZCB0byBhbnksIGFzIGRlY29kZQorICAgICAgICAgKiBhdHRyaWJ1
dGVzIGFsb25lIGRvbid0IHNheSB3aGljaCBwaXBlIGV4ZWN1dGVzIHRoZW0uCisgICAgICAgICAq
LworICAgICAgICBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfQ1ZJX1ZBKSkgeworICAgICAgICAg
ICAgcGVuZC0+aHZ4X3BpcGVfYWx1Kys7CisgICAgICAgIH0gZWxzZSBpZiAoR0VUX0FUVFJJQihv
cGNvZGUsIEFfQ1ZJX1ZBX0RWKSkgeworICAgICAgICAgICAgcGVuZC0+aHZ4X3BpcGVfYWx1ICs9
IDI7CisgICAgICAgIH0gZWxzZSBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfQ1ZJX1ZYKSkgewor
ICAgICAgICAgICAgcGVuZC0+aHZ4X3BpcGVfbXB5Kys7CisgICAgICAgIH0gZWxzZSBpZiAoR0VU
X0FUVFJJQihvcGNvZGUsIEFfQ1ZJX1ZYX0RWKSkgeworICAgICAgICAgICAgcGVuZC0+aHZ4X3Bp
cGVfbXB5ICs9IDI7CisgICAgICAgIH0gZWxzZSBpZiAoR0VUX0FUVFJJQihvcGNvZGUsIEFfQ1ZJ
X1ZTKSkgeworICAgICAgICAgICAgcGVuZC0+aHZ4X3BpcGVfc2hpZnQrKzsKKyAgICAgICAgfSBl
bHNlIGlmIChHRVRfQVRUUklCKG9wY29kZSwgQV9DVklfVlApKSB7CisgICAgICAgICAgICBwZW5k
LT5odnhfcGlwZV9wZXJtKys7CisgICAgICAgIH0KICAgICB9CiAKICAgICBwZW5kLT5udW1fcGFj
a2V0cysrOworICAgIGlmIChjdHgtPmh2eF9jb3Byb2NfZW5hYmxlZCkgeworICAgICAgICBwZW5k
LT54ZV9wYWNrZXRzKys7CisgICAgfQorICAgIGlmIChjdHgtPnBrdC5wa3RfaGFzX2h2eCkgewor
ICAgICAgICBwZW5kLT5odnhfcGFja2V0cysrOworICAgIH0KIH0KICNlbmRpZgogCi0tIAoyLjM0
LjEKCg==

