Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97E0606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORK3LzwX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdDry-0000TI-Mi; Mon, 14 Dec 2026 16:46:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xdDrx-0000Sw-DO
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:46:05 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xdDru-0007F3-SZ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:46:05 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so701555e9.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797284761; x=1797889561; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DWYcPS6k++q9NCOoQBMJ2TpwxarzhE3R+8SOlvgP0wE=;
 b=ORK3LzwXM4oliTxohbLF2glI8SrtfJsbgO6ZfcVKrHiMWVVjTUbh7E5Cgk4zwdxQ78
 VB5GXP9jWomLf/KODBPay0V/KAeiA8n1jhoum9WUXoxAqTq+b0vMeK/zQbvspgfrAQg7
 IJ0BwFeDMBFxthstQYSej9EP/nCbMMNtgPcyTkm+0KbWk51z/uRaTvQacsNFW/pImWvC
 bItp1JlaZadjyNpeq1+gaZMIGCK24oCDBjC59od5jlamAjCT4nWiMHhZWN4gAt7BJCjp
 QBXZ2EI+EL3Bgj0fakObwrOcN83+ISWXXlX4f3wcMkioVyJ8csGDNbRONSR1i1dokgGI
 e5OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797284761; x=1797889561;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DWYcPS6k++q9NCOoQBMJ2TpwxarzhE3R+8SOlvgP0wE=;
 b=TrsLM2ahZehfEBBdSJYrLUbyvM9LeY3OdcMgiy1sobFdK5qQ/YbdC4Lof1KqnxZvQH
 s5ZAAusiPOyqr+Pd8GeXw9thDXjJ/salEtJNGoDIGWu+oOSJKtbfYv0M173TUijXXyyA
 QliDr4S0ptDCp4MnXhWiL88jO8y4h3JmduNMIjwzMIDpPAtdmVQh8U0pcM8lW4GO4Z7W
 +G9D/UNG7bHWMT7f0u9MmB0+DwyIBJQXJ6+RfS8pmNmasg3xQIU1L+B0euXgG4VcO0P3
 rhOwcLHDtxiG3sq8if85R43QMQn9WKgrxSKJjEOytu3q/ctcTBAuYp0BvqJxQffjmGuv
 of1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHUwMspJng4O+rP5apxgtUSV+8E543k8JU31H/UzZMr4cKxVBko6Hoq03Bx636uY2PzB91lkkc9mOUC@nongnu.org
X-Gm-Message-State: APuU4Z8Ygln8JGPBxqO0jfE1lvUBJweN5i23mUaAmLt0ra6sWzlIm7JO
 rupHAnAZaeoLn3BRSmrYp6q+vURXfZcHnE4wp9K2MtoZ0TZfd4TfNEv63YCgVw==
X-Gm-Gg: AZFdTZeuCfTy0r41wMlXZJCFvkb3BIvI1wjW22n3fdtBv64Rw+Kq/AREa7JV6mZGu7U
 Y8Jx+Oi2mQxDRdGGzS4aP0U3nOa/cukalA6DbsUwgjjwMKSGyceKBgwCfVwhCFc1dMFZ4UHa48v
 3tPhnTOfnunz/oNHNvuox7ePBhWhFSxCt4ONw3vR5zAJOBL60Ur03szRHxKbhFaLeTkhH7+AJHb
 ouO2NsTlpbjoH2MWRHoUWKaAuK+hc2jBItx0aeR77uZizOGwKOqaPqd0psoM4LRMQPcRQgIUJov
 Wkdc8BeTYwHje0q0detGrbvrEiVuEZjnDM+7Gj54JJQj7bv4/nihKqHAHG8NPp6ookXr6j5p01C
 2nrZHuakWYoyW6gFJHyJiFbozFtPxJDmln2thes1VBbVKX0gIS/o6YOLjmlz3jpWe8zySSUwThh
 thWEqWunF53/SXSPADr4ZBYGRWSs9phNP8pS4CAMUDCzZjFBJqKDUQgVsWD1jvHBPIDJakrucUR
 GdhR1zNOIjjoafD2baAaIhHAcar/9jZDgted2MchGN07kQ98/QJhL+FkbgjU210zVej2gaUOO+u
 W7LEr8bUs655iTte4jtgKXiW4jvKntH2K47W4Zhfol5FswBk3vd44IjChJrQ1EwSfeVzmVjGMBR
 BVGfitHVu1E7OZm4DDYe0QA5uSeNF9s8IY2ufk01u9OfAjvJ/cA==
X-Received: by 2002:a05:600c:c4a6:b0:4bd:831c:e8d1 with SMTP id
 5b1f17b1804b1-4bd831cf3f6mr76150975e9.26.1797284760811; 
 Mon, 14 Dec 2026 13:46:00 -0800 (PST)
Received: from ehlo.thunderbird.net
 (dynamic-2a02-3100-24d2-4700-b589-7a95-5b01-6b4b.310.pool.telefonica.de.
 [2a02:3100:24d2:4700:b589:7a95:5b01:6b4b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e903dea912sm564022f8f.25.2026.12.14.13.46.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 13:46:00 -0800 (PST)
Date: Mon, 14 Dec 2026 21:45:56 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org, Bin Meng <bin.meng@processmission.com>,
 QEMU <qemu-devel@nongnu.org>
CC: Bin Meng <bmeng.cn@gmail.com>,
 =?ISO-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-block@nongnu.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v5_06/10=5D_hw/sd=3A_sdhci=3A_?=
 =?US-ASCII?Q?Honor_i=2EMX_uSDHC_vendor_clock_gates?=
In-Reply-To: <20261104165927.678833-7-bin.meng@processmission.com>
References: <20261104165927.678833-1-bin.meng@processmission.com>
 <20261104165927.678833-7-bin.meng@processmission.com>
Message-ID: <DD4D36E4-0195-493E-B623-F5F1422556F8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=shentey@gmail.com; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 4=2E November 2026 16:59:18 UTC schrieb Bin Meng <bin=2Emeng@processmis=
sion=2Ecom>:
>U-Boot enables i=2EMX uSDHC clocks through VEND_SPEC, so checking only
>the standard SDHCI clock-control bits drops commands and prevents
>firmware from loading its kernel from the SD card=2E
>
>Present vendor gates to the common clock check during uSDHC command
>writes, then restore the guest clock register=2E Retain the standard
>clock path used by Linux without adding vendor quirks to generic code=2E
>Report SDSTB and handle partial vendor accesses in uSDHC MMIO handlers=2E
>
>Reference: IMX6ULRM (Rev=2E2), sections 56=2E8=2E10, 56=2E8=2E12 and 56=
=2E8=2E26
>https://www=2Enxp=2Ecom/webapp/Download?colCode=3DIMX6ULRM
>
>Signed-off-by: Bin Meng <bin=2Emeng@processmission=2Ecom>
>
>---
>
>Changes in v5:
>- Use a const SDHCIState pointer in usdhc_vendor_clocks_on()
>- Drop the unnecessary QOM cast in usdhc_read()
>- Consolidate uSDHC write dispatch in a switch on word offsets
>- Preserve partial accesses and exact MIX_CTRL offset matching
>
>Changes in v3:
>- Translate vendor gates in uSDHC MMIO instead of a generic quirk
>- Preserve the standard clock path used by direct Linux boot
>- Handle partial vendor accesses and report SDSTB in uSDHC reads
>- Migrate the vendor register in an optional subsection
>
> hw/sd/sdhci=2Ec | 95 ++++++++++++++++++++++++++++++++++++++++++++-------
> 1 file changed, 83 insertions(+), 12 deletions(-)
>
>diff --git a/hw/sd/sdhci=2Ec b/hw/sd/sdhci=2Ec
>index 0c5b0ed984=2E=2Edf921b85e8 100644
>--- a/hw/sd/sdhci=2Ec
>+++ b/hw/sd/sdhci=2Ec
>@@ -1604,6 +1604,24 @@ static const VMStateDescription sdhci_hostctl2_vms=
tate =3D {
>     },
> };
>=20
>+static bool sdhci_vendor_spec_vmstate_needed(void *opaque)
>+{
>+    SDHCIState *s =3D opaque;
>+
>+    return s->vendor_spec;
>+}
>+
>+static const VMStateDescription sdhci_vendor_spec_vmstate =3D {
>+    =2Ename =3D "sdhci/vendor-spec",
>+    =2Eversion_id =3D 1,
>+    =2Eminimum_version_id =3D 1,
>+    =2Eneeded =3D sdhci_vendor_spec_vmstate_needed,
>+    =2Efields =3D (const VMStateField[]) {
>+        VMSTATE_UINT16(vendor_spec, SDHCIState),
>+        VMSTATE_END_OF_LIST()
>+    },
>+};
>+
> static bool sdhci_pending_insert_vmstate_needed(void *opaque)
> {
>     SDHCIState *s =3D opaque;
>@@ -1623,6 +1641,7 @@ static int sdhci_pre_load(void *opaque)
>     SDHCIState *s =3D opaque;
>=20
>     s->hostctl2 =3D 0;
>+    s->vendor_spec =3D 0;

In sdhci_reset() the reset value of s->vendor_spec should be 0x7809, possi=
bly gated by a dynamic cast for TYPE_IMX_USDHC=2E

Do we need a similar treatment here as well?

>     s->sdma_boundary_paused =3D false;
>     return 0;
> }
>@@ -1698,6 +1717,7 @@ const VMStateDescription sdhci_vmstate =3D {
>     },
>     =2Esubsections =3D (const VMStateDescription * const []) {
>         &sdhci_hostctl2_vmstate,
>+        &sdhci_vendor_spec_vmstate,
>         &sdhci_pending_insert_vmstate,
>         &sdhci_sdma_boundary_paused_vmstate,
>         NULL
>@@ -1801,6 +1821,10 @@ static void sdhci_bus_class_init(ObjectClass *klas=
s, const void *data)
>=20
> #define ESDHC_VENDOR_SPEC               0xc0
> #define ESDHC_FRC_SDCLK_ON              (1 << 8)
>+#define ESDHC_VENDOR_IPGEN              (1 << 11)
>+#define ESDHC_VENDOR_HCKEN              (1 << 12)
>+#define ESDHC_VENDOR_PEREN              (1 << 13)
>+#define ESDHC_VENDOR_CKEN               (1 << 14)
>=20
> #define ESDHC_DLL_CTRL                  0x60
>=20
>@@ -2051,14 +2075,67 @@ static void fsl_esdhc_le_init(Object *obj)
>     qdev_prop_set_uint8(dev, "sd-spec-version", 2);
> }
>=20
>+static bool usdhc_vendor_clocks_on(const SDHCIState *s)
>+{
>+    uint16_t clocks =3D ESDHC_VENDOR_IPGEN | ESDHC_VENDOR_HCKEN |
>+                      ESDHC_VENDOR_PEREN | ESDHC_VENDOR_CKEN;
>+
>+    return (s->vendor_spec & clocks) =3D=3D clocks;
>+}
>+
>+static uint64_t usdhc_read(void *opaque, hwaddr offset, unsigned size)
>+{
>+    SDHCIState *s =3D opaque;
>+    uint32_t value;
>+
>+    switch (offset & ~3) {
>+    case SDHC_PRNSTS:
>+        value =3D esdhc_read(opaque, SDHC_PRNSTS, 4);
>+        if ((s->vendor_spec & (ESDHC_VENDOR_IPGEN | ESDHC_VENDOR_HCKEN))=
 =3D=3D
>+            (ESDHC_VENDOR_IPGEN | ESDHC_VENDOR_HCKEN)) {
>+            value |=3D ESDHC_PRNSTS_SDSTB;
>+        }
>+        break;
>+    case ESDHC_VENDOR_SPEC:
>+        value =3D s->vendor_spec;
>+        break;
>+    default:
>+        return esdhc_read(opaque, offset, size);
>+    }
>+    return extract32(value, (offset & 3) * 8, size * 8);
>+}
>+
> static void
> usdhc_write(void *opaque, hwaddr offset, uint64_t val, unsigned size)
> {
>     SDHCIState *s =3D SYSBUS_SDHCI(opaque);
>     uint32_t value =3D (uint32_t)val;
>=20
>-    switch (offset) {
>+    switch (offset & ~3) {
>+    case SDHC_TRNMOD: {
>+        uint16_t clkcon =3D s->clkcon;
>+
>+        /* Present vendor clocks to the common command check */
>+        if (usdhc_vendor_clocks_on(s)) {
>+            s->clkcon |=3D SDHC_CLOCK_CHK_MASK;
>+        }
>+        if (offset =3D=3D SDHC_TRNMOD && size =3D=3D 4) {
>+            val |=3D s->trnmod;
>+        }
>+        sdhci_write(opaque, offset, val, size);
>+        s->clkcon =3D clkcon;
>+        break;
>+    }
>+
>+    case SDHC_CLKCON:
>+        esdhc_write(opaque, offset, val, size);
>+        break;
>+
>     case ESDHC_MIX_CTRL:
>+        if (offset !=3D ESDHC_MIX_CTRL) {
>+            esdhc_write(opaque, offset, val, size);
>+            break;
>+        }
>         /*
>          * So, when SD/MMC stack in Linux tries to write to "Transfer
>          * Mode Register", uSDHC i=2EMX quirk code will translate it
>@@ -2076,16 +2153,10 @@ usdhc_write(void *opaque, hwaddr offset, uint64_t=
 val, unsigned size)
>         s->trnmod =3D value & UINT16_MAX;
>         break;
>=20
>-    case SDHC_TRNMOD:

Any reason this label is moved to the top?

With the reset value implemented and the other comments considered:

Reviewed-by: Bernhard Beschow <shentey@gmail=2Ecom>

>-        /*
>-         * Similar to above, but this time a write to "Command
>-         * Register" will be translated into a 4-byte write to
>-         * "Transfer Mode register" where lower 16-bit of value would
>-         * be set to zero=2E So what we do is fill those bits with
>-         * cached value from s->trnmod and let the SDHCI
>-         * infrastructure handle the rest
>-         */
>-        sdhci_write(opaque, offset, val | s->trnmod, size);
>+    case ESDHC_VENDOR_SPEC:
>+        value =3D deposit32(s->vendor_spec, (offset & 3) * 8,
>+                          size * 8, value);
>+        esdhc_write(opaque, ESDHC_VENDOR_SPEC, value, 4);
>         break;
>=20
>     default:
>@@ -2095,7 +2166,7 @@ usdhc_write(void *opaque, hwaddr offset, uint64_t v=
al, unsigned size)
> }
>=20
> static const MemoryRegionOps usdhc_mmio_ops =3D {
>-    =2Eread =3D esdhc_read,
>+    =2Eread =3D usdhc_read,
>     =2Ewrite =3D usdhc_write,
>     =2Evalid =3D {
>         =2Emin_access_size =3D 1,

