Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CEF606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JhPztgjP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VCdMQB/F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sG-0002hT-8C; Wed, 16 Dec 2026 21:05:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sA-0002g2-Fk
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:34 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s8-0008Kf-7F
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:34 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu2A41744450
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cIoUG9RkHMbetdQTI/Dbwvux7FL4l5/5sUEsyBmD3EA=; b=JhPztgjPJToIDcSA
 bBNDlepZH0UVayR95SOE96cg6swTGv4lXCFAjraVODtFqrmhtbL2BDyie97ttAfL
 IW7yIGXNu5JqM4C38RvghsZDGQiKPqczqW9+DcWpB5VWVvqVGxNGpD0T9R3EEaX9
 VQWOQALAaMiH8lnoh1C4AFbS6nFy//G3L6ThLew5FwGEIPaKEAi+6IxRV4mtkvB3
 ZGDbvEgxuzDYx4FPdudPReXLRm2voNdLHd15YWtcJMyU2neKIQETrQa8HXxubEvo
 Q35C0/QisPKeVvbWLZisj7kLE2CeJhLkPeCvwePPyzVU4sIU7nrRctAFyfuZxdgn
 L2d8lw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e1k4s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-389f9f0bdaaso660088eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473130; x=1798077930; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cIoUG9RkHMbetdQTI/Dbwvux7FL4l5/5sUEsyBmD3EA=;
 b=VCdMQB/FySu4NvxdcbXG+NivUF3kCn0FotWOTwdDRmziWS+ou7LHmF32WB/9kPqMP4
 SslLG4EWhEaSLaJiUog6VoqW+maWoeBZJIjbBefsPdr/wa7LzB4NIYqA/4YsDfUynDn4
 KdMezeCqVwAt4kFna1EJ6ggFdtu+qSNswdoSAqd5Nc+PzYL5Fi/attio08gGqLvhbNUT
 6fPEvD3gOIvaBJdTQekiseqzy42PTZuZVeZsyrCMGRm2zNs9dYTlY6JZo0G8S/v4btDh
 M7xq1R+26st1rgdKLPfwwEk3hvc9VkhuQYYREW8IP8W2ddsphs8hZSK+cT3xZE/FgHyF
 W5lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473130; x=1798077930;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cIoUG9RkHMbetdQTI/Dbwvux7FL4l5/5sUEsyBmD3EA=;
 b=r+AKKZnS41/ry/4b8F75I0/snIiU/tobt8gUnHm/VhDYddjTgJyQ51qIAziHhYlpLA
 PovJuJP3ECnL1gZi5aJTh0tml3wZthywUmKU+BEiLEH6P7UzvKwIIA8hrfwor+8Va0yA
 b8z1wU0JWXLQ8Xm5YH6fgCY5pdkZJs/ZwPMnOgNA5pO4yikfsT3wzXN9bO+ksv0GnIwW
 bkbY4A0fZWMpTm4oWWwobVsIy2k+JSehvKfRaI2id57aKjvOfB7dMjhs6Or/ryh+ETr/
 C8ZxkrvDLu2j7awvzCEMxscNCbyD3ca5AI5JPUVZ4Y+ZZsnS88n7CnkcbBpn/UAI1He6
 fDOA==
X-Gm-Message-State: AB4q+uEpPxQjEvMZ6cqlhveY3C8qSMOeCdpNZeSc7R08Ofo+yUaPtFTi
 trovYkAEa56oJCXWhx+awLfz05G9TDLYyQ3lOEaxlT2WG/tYOoMK3jKEyZFpwKOfiiRqONO6srJ
 esXgHNJQHhJ9bQST4gYOh8nGhio28mxIEgn8iNi7e4sy05n2EoO+tkPfjo7tfAGvd1w==
X-Gm-Gg: AZFdTZfdFcFjAYt23pMTApIs1CGbIvGyWe3fhHXRmc0/XXBMsy8ARabcswAAGg3Ccjg
 o1BQ6opfAiwuvC/ogxZLM1W+p98yFEfwcvvdQB7cucHQb771a5lBKm9SEu6hA7Y0fjC+/jHyWbu
 v4ttV02L40/RnrBcKv3Wx8N9h+ygLAOiiHKMKTKLSPOEQxjAnc5Q22QNy5f15oEudG+ekjvWMTs
 QnV1HB2n03RXwxOU5Cl/l3ISnc2R7ClrheKc82HNxZpeqx/YdcT5Cubtl84zOUQMPBW5DG1CLgU
 Fmhgxk5pporEAZI/QmHGh5FidHIA4qMKmS0tlbcAvLxKnn1fcoTm3Vk2rVCRqIZ1hyuZdiEtek+
 Iu+HQvXFyX/rdKRHGp2shZoTedC/KZSXkp4gSPFaw5+KumGBIWdoCFPPemwOiTN5WePzSI70BB7
 gEJVBN1T1VP+PRNtjJPCQ3fyc+xWDN00/Q
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id
 5a478bee46e88-38a7262b5bbmr268890eec.27.1797473130117; 
 Wed, 16 Dec 2026 18:05:30 -0800 (PST)
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id
 5a478bee46e88-38a7262b5bbmr268866eec.27.1797473129678; 
 Wed, 16 Dec 2026 18:05:29 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:28 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, qemu-stable@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 10/35] target/hexagon: fix vilog2 of a negative qf16 NaN or Inf
Date: Wed, 16 Dec 2026 18:04:38 -0800
Message-Id: <20261217020503.579134-11-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23436b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=YphXdGkKYECKL9af8ssA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: KE3d8npsAOC1Z2pC5JC1pJAqDRoqh0tL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX+R2vZDawMPJ6
 56AZbByTdkqwqM/Y1piLQPCbEMANuknvRxZtk1Jxbm697guOdSLaZlUQlL58Xi9e4FDKj0dBWB0
 yjjYKSPWJK/qrxwiwviGR8uOomr34Q8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX76eGlBooW2GT
 8uPrGeYp7kYu1v/edXI6+W5G6+tgC6QzsUuRLqx7VCRY/au1lX1JQvc5t50ukSqjX24tCBwCAcf
 IbNb/IPgQnKs/kI+HHJElv/2ITFji8BTeeG2iGJh2OakKUkdWbxLz36ZJwMEbSiVPrBG5szteKR
 0bp4p8hIipnxMpbit4mtB2w4oYbQTcN8XXpq2uQbIIiVWK2FvzGUUAwDCmgWp9FjdXtgaQP7na5
 OIRHnQFVaA3j2zBl7tZQlZgJgjbbOewD2DrOWFIFsqKLEihmxfGo4M8RCvjcoCs57xJLqbXtP0H
 HyD6b8C3oH+8jt2V4D+hVnoQdQwi21M/2v9DLSR4f5CJjUJSgiwiqfqI64kOWypLl4+jEHZeI1L
 Up+Sqgq+lDlzPBl/AhrPeh52nArbcIqRplGrjVA+GtkKtKZHmHY8MLCUbUSajDsRb3e5dCLiPL/
 Aliiau5aH/3F5q/YKCg==
X-Proofpoint-ORIG-GUID: KE3d8npsAOC1Z2pC5JC1pJAqDRoqh0tL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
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

cWZfdmlsb2cyKCkgZ290IHRoZSBxZjE2IHZhbHVlIHNpZ24gZXh0ZW5kZWQsIHNvIGEgbmVnYXRp
dmUgTmFOIG9yCmluZmluaXR5IHdhcyB0YWtlbiBhcyBhbiBvcmRpbmFyeSBudW1iZXIuICBVc2Ug
aXRzIDE2IGJpdHMuCgpGaXhlczogMjYzM2RhMWUxMjdmICgidGFyZ2V0L2hleGFnb246IGFkZCB0
aGUgUUZsb2F0IGxvZ2ljIikKQ2M6IHFlbXUtc3RhYmxlQG5vbmdudS5vcmcKUmV2aWV3ZWQtYnk6
IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2ln
bmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0K
IHRhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9xZmxvYXQuYyB8ICAyICstCiB0ZXN0cy90Y2cvaGV4
YWdvbi9xZmxvYXRfdjgxLmMgICAgfCA0MiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
CiAyIGZpbGVzIGNoYW5nZWQsIDQzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYg
LS1naXQgYS90YXJnZXQvaGV4YWdvbi9tbXZlYy9odnhfcWZsb2F0LmMgYi90YXJnZXQvaGV4YWdv
bi9tbXZlYy9odnhfcWZsb2F0LmMKaW5kZXggZjg2NWM0ZTgxZGUuLjM4ZGUyNWI0Y2ViIDEwMDY0
NAotLS0gYS90YXJnZXQvaGV4YWdvbi9tbXZlYy9odnhfcWZsb2F0LmMKKysrIGIvdGFyZ2V0L2hl
eGFnb24vbW12ZWMvaHZ4X3FmbG9hdC5jCkBAIC02MzksNyArNjM5LDcgQEAgaW50IHFmX3ZpbG9n
MihmX3R5cGUgdHlwZSwgdWludDMyX3QgYSwgdWludDhfdCBhX2V4dCkKICAgICAgICAgcmV0dXJu
IHAuY2xzID09IGZsb2F0X2NsYXNzX3plcm8gPyBRRjMyX0lMT0cyX1pFUk9fRVhQIDogcC5leHA7
CiAgICAgfQogICAgIGlmICh0eXBlID09IEVYVFFGMTYpIHsKLSAgICAgICAgdWludDMyX3QgcmF3
ID0gKGEgPDwgNCkgfCAoYV9leHQgJiBFWFQxNl9CSVRNQVNLKTsKKyAgICAgICAgdWludDMyX3Qg
cmF3ID0gKChhICYgMHhmZmZmKSA8PCA0KSB8IChhX2V4dCAmIEVYVDE2X0JJVE1BU0spOwogICAg
ICAgICBGbG9hdFBhcnRzNjQgcDsKIAogICAgICAgICBpZiAoaXNfZXh0cWYxNl9uYW4ocmF3KSkg
ewpkaWZmIC0tZ2l0IGEvdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4MS5jIGIvdGVzdHMvdGNn
L2hleGFnb24vcWZsb2F0X3Y4MS5jCmluZGV4IDNhNjZhYzZlOTVhLi5iNmM4YTJlMDRhOCAxMDA2
NDQKLS0tIGEvdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4MS5jCisrKyBiL3Rlc3RzL3RjZy9o
ZXhhZ29uL3FmbG9hdF92ODEuYwpAQCAtOTUsNiArOTUsNDcgQEAgc3RhdGljIHZvaWQgdGVzdF9x
ZjMyKHZvaWQpCiAgICAgY2hlY2tfb3V0cHV0X3coX19MSU5FX18sIDMpOwogfQogCisvKgorICog
VGhlIGV4cG9uZW50IG9mIHRoZSBOYU5zIGFuZCBpbmZpbml0aWVzIG9mIHFmMTY6IGEgbmVnYXRp
dmUgb25lIGlzIGEgcWYxNgorICogdmFsdWUgd2l0aCB0aGUgc2lnbiBiaXQgc2V0LCB3aGljaCBt
dXN0IG5vdCBiZSBleHRlbmRlZCB0byBtb3JlIHRoYW4gMTYgYml0cy4KKyAqLworc3RhdGljIHZv
aWQgdGVzdF9xZjE2X2lsb2cyX25hbl9pbmYodm9pZCkKK3sKKyAgICBhc20gdm9sYXRpbGUoCisg
ICAgICAgICJyMCA9ICMwXG4iCisgICAgICAgICJ2MiA9IHZzcGxhdChyMClcbiIKKyAgICAgICAg
InIwID0gIzB4ZmMwMGZjMDBcbiIKKyAgICAgICAgInYxID0gdnNwbGF0KHIwKVxuIgorICAgICAg
ICAidjAucWYxNiA9IHZhZGQodjEuaGYsIHYyLmhmKVxuIgorICAgICAgICAidjMudyA9IHZpbG9n
Mih2MC5xZjE2KVxuIgorICAgICAgICAicjAgPSAjMHhmZTAwZmUwMFxuIgorICAgICAgICAidjEg
PSB2c3BsYXQocjApXG4iCisgICAgICAgICJ2MC5xZjE2ID0gdmFkZCh2MS5oZiwgdjIuaGYpXG4i
CisgICAgICAgICJ2NC53ID0gdmlsb2cyKHYwLnFmMTYpXG4iCisgICAgICAgICJyMCA9ICMweDdj
MDA3YzAwXG4iCisgICAgICAgICJ2MSA9IHZzcGxhdChyMClcbiIKKyAgICAgICAgInYwLnFmMTYg
PSB2YWRkKHYxLmhmLCB2Mi5oZilcbiIKKyAgICAgICAgInY1LncgPSB2aWxvZzIodjAucWYxNilc
biIKKyAgICAgICAgInIwID0gIzB4N2UwMDdlMDBcbiIKKyAgICAgICAgInYxID0gdnNwbGF0KHIw
KVxuIgorICAgICAgICAidjAucWYxNiA9IHZhZGQodjEuaGYsIHYyLmhmKVxuIgorICAgICAgICAi
djYudyA9IHZpbG9nMih2MC5xZjE2KVxuIgorICAgICAgICAidm1lbXUoJVtvdXQwXSkgPSB2M1xu
IgorICAgICAgICAidm1lbXUoJVtvdXQxXSkgPSB2NFxuIgorICAgICAgICAidm1lbXUoJVtvdXQy
XSkgPSB2NVxuIgorICAgICAgICAidm1lbXUoJVtvdXQzXSkgPSB2NlxuIgorICAgICAgICA6Cisg
ICAgICAgIDogW291dDBdICJyIigmb3V0cHV0WzBdKSwgW291dDFdICJyIigmb3V0cHV0WzFdKSwK
KyAgICAgICAgICBbb3V0Ml0gInIiKCZvdXRwdXRbMl0pLCBbb3V0M10gInIiKCZvdXRwdXRbM10p
CisgICAgICAgIDogInIwIiwgInYwIiwgInYxIiwgInYyIiwgInYzIiwgInY0IiwgInY1IiwgInY2
IiwgIm1lbW9yeSIpOworCisgICAgZXhwZWN0X2goMCwgMHg3ZmZlKTsKKyAgICBleHBlY3RfaCgx
LCAweDdmZmYpOworICAgIGV4cGVjdF9oKDIsIDB4N2ZmZSk7CisgICAgZXhwZWN0X2goMywgMHg3
ZmZmKTsKKyAgICBjaGVja19vdXRwdXRfaChfX0xJTkVfXywgNCk7Cit9CisKIC8qCiAgKiBBIG5l
Z2F0aXZlIHBvd2VyIG9mIHR3byBpcyByZXByZXNlbnRhYmxlIHdpdGggdGhlIGV4cG9uZW50IGJl
bG93LCBzbyBpdCBpcwogICogdGhlIGV4cG9uZW50IG9mIGEgc3VtIHdpdGggYSB6ZXJvLCBhcyBp
biB0aGUgbmVnYXRpb24gb2YgYSB2YWx1ZSB0aGF0IHJvdW5kcwpAQCAtNTM2LDYgKzU3Nyw3IEBA
IGludCBtYWluKCkKICAgICB0ZXN0X3FmMTYoKTsKICAgICB0ZXN0X3FmMzIoKTsKICAgICB0ZXN0
X3FmX25lZ2F0aXZlX3Bvd2VyX29mX3R3bygpOworICAgIHRlc3RfcWYxNl9pbG9nMl9uYW5faW5m
KCk7CiAgICAgdGVzdF9xZjMyX2JmX2NvbnZlcnNpb24oKTsKICAgICB0ZXN0X3FmX3plcm9fbmVn
YXRpdmUoKTsKICAgICB0ZXN0X3FmX2VuY29kaW5nKCk7Ci0tIAoyLjM0LjEKCg==

