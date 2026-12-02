Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2AF606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=W/zNnYJ0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VQcN8fVM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QZKHnH6+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NyN8L3+w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Giex610hh56KwN3c/QNGxI7zUuI2HB6I/Cm3z7IiJ7s=; b=W/zNnYJ0eCAZPe5+ke676Xy3tF
	0DEAvzbdvyfR87GnCIhGDxA2/J3wQSZq1yYBtXMzJzF5ASpQ2x1mfCOrkJUTpvEqDbU60RysTvUMZ
	q1qLo+2wKKiFKe6xVwThv4yNhcSSLGqNB8HvDf/aQLv4xeKXK1g5weA3Z16ajqbrEQLU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYfSA-000000001FH-2ibI;
	Wed, 02 Dec 2026 08:12:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYfS7-000000001Ca-1z21
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:12:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1Kg35/t77XHCyZYHrKlbcSD6GwTqDIDTG7smS8tCYBI=; b=VQcN8fVMY4e1aaVn5/PFsG7q3p
 wvyDSxwC9yYUwCqp/l7STC1it9nklkUaK2ymXjXbxMfDAaurPxABMEhRBwDbWMQVBcHsAyIUZVX00
 cy61X14tTwfsL7W54kn+cjC1Qtw5r/PJwFFXHiUQe3Mvr98sUk0tz+EpiXuO2jB2Uboo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1Kg35/t77XHCyZYHrKlbcSD6GwTqDIDTG7smS8tCYBI=; b=QZKHnH6+ClcDqjisBSB59xrbx+
 7afye8jqAsEF08lUY/hMfdWH02E0Hb6qGTjSBAH92GK68xoA8tDAst7E5LF73w6MKi7wmTkbrdWik
 igIrB61AQjflCsC5yg+YkbvIQmtKEoBXAAFZ1e3mt14WwiFwcMK6tXKx/vh7ZblcOr8s=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYfS5-0000000014o-3cGl for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:12:35 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso2285583f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 00:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796199147; x=1796803947; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1Kg35/t77XHCyZYHrKlbcSD6GwTqDIDTG7smS8tCYBI=;
 b=NyN8L3+wvsyorI5n3uPUD1ogwgBzZt+UvpaMM+WOLOOSZctc3FNQNig1KIVUFYQv4I
 +XLSt5OBJ8CrhViIhBLbY1JvoIDQpx3mgLWNaSAWMH5ETX49elnkWja1cOhmfTG1wUIG
 sTiUDT7AxKnEQ5oUxZunl8PO9pPF8QvaJ3tN93+RSTqxsB8a4SWuAtO1rl3T8CnyHJaF
 Va61eEXm85B7gBqQH7l/fNsY7URgrVAulgr9L7++CwpBHdSdtSnps3NZzzlgQB7DhRzx
 14aQFYwsmjjE0LHOhZdXw08+Dqx7GS7Cf6wmL6mNaFXKUgCJdrdy4uxCK3YDDR6IAQ4N
 3IBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796199147; x=1796803947;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1Kg35/t77XHCyZYHrKlbcSD6GwTqDIDTG7smS8tCYBI=;
 b=AdmXJsJkFgJmMnbI/KHK0BOL9ong85ragRzEiL9Y5Fmqza+hN6x++YsOtO/9aIgNCr
 hq/JsbOQP2PTon/s9mBAydhPm10iOM+VL8ZE7Lc7e9dSQ4eZybFOCcPmttq+9OwFXLef
 z1zD4mbgvCXlThFZzUSJXoYqbx8lvAwXI6U0tCB2IJLRn8kxiy6z2kzRvtmL5vwSbzB5
 dzHi6eQCqUhEHfUXW3JH9KE0OfKFZxI4AdDtTJymrKgHQ14QMx6Au1qXyaqjHxDi2WGX
 GUO7wh0BdlPTED99ttLxYZ0LvlSK74dr7rwEv1n44STgoXx3aq0fQvmS2tl8p9cxotHW
 7wCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFuziu/Kgjf4FjHlryWftPOh5SD+r2PKPLWd2va7YX5/YCd8pjhWCgV+pZDGHOlj4ncm21KLhBZDibyN/TW@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+eoWUU1U/AGZmtxLiFEa1OA79vOnSBY53gBCDnX1MJSBSMqvRd
 j/56ERV87HQHzdErVYYUB3ifAI8hTYV/cnJtbamlyDQZD4qUz1w+VXotQJLM6RDXtMIRnxz7yTy
 yTtnDvMgiYp7LsUgW6w46fMFuRKghe44cw+xQtlOzCo1DSKJgFXcXU7o5yqZ4JW1g5i6O
X-Gm-Gg: AZFdTZeyXiPJfOJTeIkPVxjaaUIey8kGGOoUKKN/VrCcOrbJZR7cAyQSOw633vz2JDj
 yMqvkiAz1HlMaGrsHpemZwr9uytVxheeQDxTABcIRvgkmjKTcTk6ihvH054v56gS2GUHXj6h7Xn
 OygQIqhsn1bK9r6brgtdAYrmv3+oMB2MYcyxb/drS1BjmnNgPGClXqF/b7b/8zKYbE45oFheFY1
 5u4m1vSiddyc3dpdhE2Yy863pLrdsKPnNCzvLLPNGUrMNhDresjN7/EJMX5jqCqo8cq14GAqpAr
 EfwuPxcARrOcUch1PYBJmFAtoYH7+8jKRrm99F5wmj7FPlycpwPhF32PawCIs7gqbW30eMW2sqc
 aUuHRWadwm3hqbvdlxqfM27zbyLiTMn2cfI1v7ypOCS3GXTR1GOkgZsbrrwYCEiiaIQNKicXxWg
 3BFCIKqyeFVWOBqmWeZGlA1FRKIMwAmL5Oltx++55f+w0T6uDWleY/9NI97lCLPjA4r8gIDgg/a
 sDIk3ZPawPV+RJ4D6tROVuGM5a89+l8rYJ4ml58vdLztuYiBOy57zdTGTXhnqZ+9lrME3d1GIO8
 aqbMTnfORciYSYIwjzQ4wzuRT5JTglJY3OYJPC/brrKOlbXL3aeYR8oY0xSlIXatp4F5Avry5/W
 FyYJZPRbnCbHOqcUtnzyFCtAFSflhN5D7ewTUCPZJupHJh0Zeel8hZQaRbQ8x3rHwnph9EVgjKW
 QZyoEKKr9oseRJ91Smgl8HwqVQgJ+D0Cx2Vbo=
X-Received: by 2002:a05:6000:2b94:b0:4a8:714:7ad4 with SMTP id
 ffacd0b85a97d-4abb59e28a5mr48370955f8f.32.1796199147174; 
 Wed, 02 Dec 2026 00:12:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm72751484f8f.6.2026.12.02.00.12.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:12:26 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 08:12:26 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
X-Gerrit-Change-Number: 2379
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2379?usp=email>
X-Gerrit-Commit: 00976361424c91638c94b4f81f8e952f887b4b16
In-Reply-To: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkllNWQyMDllMDViNjg4MmVmNjc5ZTVjNWQ5NTcxMWM4ZjQxNjUxNWQ2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <817b30e13e40004e7d6d165985ea546cfa69e7e6-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYfS5-0000000014o-3cGl
Subject: [Openvpn-devel] [S] Change in openvpn[master]: fdmisc: Avoid sign
 conversion warning on Windows
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7875308951039783889=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7875308951039783889==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7jZ8llqqJOw="; charset=UTF-8

--7jZ8llqqJOw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2379?usp=3Demail )

Change subject: fdmisc: Avoid sign conversi=
on warning on Windows
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

fdmisc: Avoid sign conversion warning on Windows

ioctlsocket ta=
kes a long but at least MinGW
defines the ioctl numbers as unsigned long,
s=
o a cast is required=2E

Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515=
d6
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Raz=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2379
Message-Id: <20261201203831=2E4783-1-gert@greenie=
=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42325=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/fdmisc=2Ec
1 file changed, 1 insertion(+), 1=
0 deletions(-)




diff --git a/src/openvpn/fdmisc=2Ec b/src/openvpn/fdmisc=
=2Ec
index e715964=2E=2Ee9d310f 100644
--- a/src/openvpn/fdmisc=2Ec
+++ b/s=
rc/openvpn/fdmisc=2Ec
@@ -31,18 +31,13 @@
 
 #include "memdbg=2Eh"
 
-#if d=
efined(_WIN32) && (defined(__GNUC__) || defined(__clang__))
-#pragma GCC di=
agnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-=

 /* Set a file descriptor to non-blocking */
 bool
 set_nonblock_action(so=
cket_descriptor_t fd)
 {
 #ifdef _WIN32
     u_long arg =3D 1;
-    if (ioc=
tlsocket(fd, FIONBIO, &arg))
+    if (ioctlsocket(fd, (long)FIONBIO, &arg))=

     {
         return false;
     }
@@ -55,10 +50,6 @@
     return true;
=
 }
 
-#if defined(_WIN32) && (defined(__GNUC__) || defined(__clang__))
-#pr=
agma GCC diagnostic pop
-#endif
-
 /* Set a file descriptor to not be passe=
d across execs */
 bool
 set_cloexec_action(socket_descriptor_t fd)

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95=
711c8f416515d6
Gerrit-Change-Number: 2379
Gerrit-PatchSet: 3
Gerrit-Owner: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--7jZ8llqqJOw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2379?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">fdmisc: Avoid sign conversion warn=
ing on Windows<br><br>ioctlsocket takes a long but at least MinGW<br>define=
s the ioctl numbers as unsigned long,<br>so a cast is required=2E<br><br>Ch=
ange-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6<br>Signed-off-by: Frank =
Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2379<br>Message-Id: &lt;20261201203831=2E4783-1-gert@greenie=2Em=
uc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2E=
sourceforge=2Enet/msg42325=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@g=
reenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/fdmisc=2Ec<br>1 file changed,=
 1 insertion(+), 10 deletions(-)<br><br></pre>
<pre style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/=
fdmisc=2Ec b/src/openvpn/fdmisc=2Ec</span><br><span>index e715964=2E=2Ee9d3=
10f 100644</span><br><span>--- a/src/openvpn/fdmisc=2Ec</span><br><span>+++=
 b/src/openvpn/fdmisc=2Ec</span><br><span>@@ -31,18 +31,13 @@</span><br><sp=
an> </span><br><span> #include &quot;memdbg=2Eh&quot;</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;=
&amp; (defined(__GNUC__) || defined(__clang__))</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign=
-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#end=
if</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /=
* Set a file descriptor to non-blocking */</span><br><span> bool</span><br>=
<span> set_nonblock_action(socket_descriptor_t fd)</span><br><span> {</span=
><br><span> #ifdef _WIN32</span><br><span>     u_long arg =3D 1;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    if (ioctlsocket(fd, FIONBIO,=
 &amp;arg))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (=
ioctlsocket(fd, (long)FIONBIO, &amp;arg))</span><br><span>     {</span><br>=
<span>         return false;</span><br><span>     }</span><br><span>@@ -55,=
10 +50,6 @@</span><br><span>     return true;</span><br><span> }</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(_W=
IN32) &amp;&amp; (defined(__GNUC__) || defined(__clang__))</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-</span><br><span> /* Set a file descriptor to no=
t be passed across execs */</span><br><span> bool</span><br><span> set_cloe=
xec_action(socket_descriptor_t fd)</span><br></pre><p>To view, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail">change 23=
79</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: Ie5d209e05b6882ef679e5c5d95711c8f416515d6 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2379 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichten=
held &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--7jZ8llqqJOw=--


--===============7875308951039783889==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7875308951039783889==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7875308951039783889==--

